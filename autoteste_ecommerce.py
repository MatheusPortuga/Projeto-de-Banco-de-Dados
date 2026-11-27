
import mysql.connector
from getpass import getpass
from datetime import date


# CONEXÃO
def criar_conexao():
    return mysql.connector.connect(
        host=host,
        database=banco,
        user=usuario,
        password=senha,
        port=3306,
        connection_timeout=10
    )


# TESTE 1: CONEXÃO
def testar_conexao():
    try:
        conexao = criar_conexao()
        conexao.close()

        print("[OK] Conexão com o banco.")
        return True

    except Exception as erro:
        print(f"[ERRO] Conexão: {erro}")
        return False


# TESTE 2: ESTOQUE E ENDEREÇO
def testar_consultas():
    conexao = criar_conexao()
    cursor = conexao.cursor()

    try:
        cursor.execute("""
            SELECT Nome_Produto, Estoque
            FROM PRODUTO
            WHERE ID_Produto = 101
        """)

        produto = cursor.fetchone()

        cursor.execute("""
            SELECT Rotulo, CEP, Logradouro, Numero, Cidade_UF
            FROM ENDERECO
            WHERE CPF_Cliente = %s
        """, ("11122233344",))

        enderecos = cursor.fetchall()

        if produto and enderecos:
            print("[OK] Consulta de estoque.")
            print("[OK] Consulta de endereço.")
            return True

        print("[ERRO] Consulta não retornou os dados esperados.")
        return False

    except Exception as erro:
        print(f"[ERRO] Consultas: {erro}")
        return False

    finally:
        cursor.close()
        conexao.close()


# TESTE 3: COMPRA SIMULADA COM ROLLBACK
def testar_compra():
    conexao = criar_conexao()
    cursor = conexao.cursor()

    try:
        conexao.start_transaction()

        cpf = "11122233344"
        id_produto = 102
        quantidade = 1
        rotulo = "Casa"

        cursor.execute("""
            SELECT 1
            FROM ENDERECO
            WHERE CPF_Cliente = %s
              AND Rotulo = %s
        """, (cpf, rotulo))

        if cursor.fetchone() is None:
            raise Exception("Endereço não encontrado.")

        cursor.execute("""
            SELECT Nome_Produto, Preco, Estoque
            FROM PRODUTO
            WHERE ID_Produto = %s
            FOR UPDATE
        """, (id_produto,))

        produto = cursor.fetchone()

        if produto is None:
            raise Exception("Produto não encontrado.")

        nome, preco, estoque = produto

        if estoque < quantidade:
            raise Exception("Estoque insuficiente.")

        cursor.execute("""
            INSERT INTO PEDIDO
            (Data_Compra, Situacao, Rotulo, CPF_Cliente)
            VALUES (%s, %s, %s, %s)
        """, (date.today(), "Realizado", rotulo, cpf))

        id_pedido = cursor.lastrowid

        cursor.execute("""
            INSERT INTO ITEM_PEDIDO
            (Quantidade, Preco_Unitario, ID_Pedido, ID_Produto)
            VALUES (%s, %s, %s, %s)
        """, (quantidade, preco, id_pedido, id_produto))

        cursor.execute("""
            UPDATE PRODUTO
            SET Estoque = Estoque - %s
            WHERE ID_Produto = %s
        """, (quantidade, id_produto))

        cursor.execute("""
            SELECT Estoque
            FROM PRODUTO
            WHERE ID_Produto = %s
        """, (id_produto,))

        novo_estoque = cursor.fetchone()[0]

        if novo_estoque != estoque - quantidade:
            raise Exception("Estoque não foi atualizado corretamente.")

        conexao.rollback()

        print("[OK] Compra simulada.")
        print("[OK] Estoque atualizado durante a transação.")
        print("[OK] ROLLBACK executado.")
        return True

    except Exception as erro:
        conexao.rollback()
        print(f"[ERRO] Compra simulada: {erro}")
        return False

    finally:
        cursor.close()
        conexao.close()


# TESTE 4: ESTOQUE INSUFICIENTE
def testar_estoque_insuficiente():
    conexao = criar_conexao()
    cursor = conexao.cursor()

    try:
        conexao.start_transaction()

        id_produto = 102
        quantidade = 1000
        cpf = "11122233344"

        cursor.execute("""
            SELECT Estoque
            FROM PRODUTO
            WHERE ID_Produto = %s
            FOR UPDATE
        """, (id_produto,))

        resultado = cursor.fetchone()

        if resultado is None:
            raise Exception("Produto não encontrado.")

        estoque = resultado[0]

        cursor.execute("""
            SELECT COUNT(*)
            FROM PEDIDO
            WHERE CPF_Cliente = %s
        """, (cpf,))

        pedidos_antes = cursor.fetchone()[0]

        # Simular rejeição da compra
        if estoque < quantidade:
            conexao.rollback()

            cursor.execute("""
                SELECT Estoque
                FROM PRODUTO
                WHERE ID_Produto = %s
            """, (id_produto,))

            estoque_depois = cursor.fetchone()[0]

            cursor.execute("""
                SELECT COUNT(*)
                FROM PEDIDO
                WHERE CPF_Cliente = %s
            """, (cpf,))

            pedidos_depois = cursor.fetchone()[0]

            if estoque == estoque_depois and pedidos_antes == pedidos_depois:
                print("[OK] Compra rejeitada por estoque insuficiente.")
                print("[OK] Estoque preservado.")
                print("[OK] Nenhum pedido criado.")
                return True

            print("[ERRO] Banco alterado indevidamente.")
            return False

        print("[ERRO] Estoque deveria ser insuficiente.")
        conexao.rollback()
        return False

    except Exception as erro:
        conexao.rollback()
        print(f"[ERRO] Estoque insuficiente: {erro}")
        return False

    finally:
        cursor.close()
        conexao.close()


# TESTE 5: HISTÓRICO E RELATÓRIOS
def testar_historico_relatorios():
    conexao = criar_conexao()
    cursor = conexao.cursor()

    try:
        cpf = "11122233344"

        # HISTÓRICO
        cursor.execute("""
            SELECT P.ID_Pedido, PR.Nome_Produto,
                   IP.Quantidade,
                   IP.Preco_Unitario,
                   (IP.Quantidade * IP.Preco_Unitario) AS Total
            FROM PEDIDO P
            INNER JOIN ITEM_PEDIDO IP
                ON P.ID_Pedido = IP.ID_Pedido
            INNER JOIN PRODUTO PR
                ON IP.ID_Produto = PR.ID_Produto
            WHERE P.CPF_Cliente = %s
        """, (cpf,))

        historico = cursor.fetchall()

        if not historico:
            print("[ERRO] Histórico vazio.")
            return False

        print("[OK] Histórico de compras.")

        # RELATÓRIO POR CATEGORIA
        cursor.execute("""
            SELECT C.Tipo_Produto,
                   SUM(IP.Quantidade),
                   SUM(IP.Quantidade * IP.Preco_Unitario)
            FROM ITEM_PEDIDO IP
            INNER JOIN PRODUTO PR
                ON IP.ID_Produto = PR.ID_Produto
            INNER JOIN CATEGORIA C
                ON PR.Tipo_Produto = C.Tipo_Produto
            GROUP BY C.Tipo_Produto
        """)

        categorias = cursor.fetchall()

        # RELATÓRIO POR MARCA
        cursor.execute("""
            SELECT M.Nome_Marca,
                   SUM(IP.Quantidade),
                   SUM(IP.Quantidade * IP.Preco_Unitario)
            FROM ITEM_PEDIDO IP
            INNER JOIN PRODUTO PR
                ON IP.ID_Produto = PR.ID_Produto
            INNER JOIN MARCA M
                ON PR.Nome_Marca = M.Nome_Marca
            GROUP BY M.Nome_Marca
        """)

        marcas = cursor.fetchall()

        if categorias and marcas:
            print("[OK] Relatório por categoria.")
            print("[OK] Relatório por marca.")
            return True

        print("[ERRO] Relatórios não retornaram dados.")
        return False

    except Exception as erro:
        print(f"[ERRO] Histórico/relatórios: {erro}")
        return False

    finally:
        cursor.close()
        conexao.close()


# EXECUÇÃO DOS TESTES
if __name__ == "__main__":

    host = getpass("Host: ")
    banco = getpass("Banco de dados: ")
    usuario = getpass("Usuário: ")
    senha = getpass("Senha: ")

    testes = [
        testar_conexao,
        testar_consultas,
        testar_compra,
        testar_estoque_insuficiente,
        testar_historico_relatorios
    ]

    aprovados = 0

    for teste in testes:
        resultado = teste()

        if resultado:
            aprovados += 1

    print(f"\nTestes aprovados: {aprovados}/{len(testes)}")

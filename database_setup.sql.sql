SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


CREATE TABLE `CATEGORIA` (
  `Tipo_Produto` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `CATEGORIA` (`Tipo_Produto`) VALUES
('Áudio'),
('Monitores'),
('Notebooks'),
('Smartphones'),
('Smartwatches'),
('Tablets');

CREATE TABLE `CLIENTE` (
  `CPF_Cliente` char(11) NOT NULL,
  `Nome` varchar(100) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `Data_de_Nascimento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `CLIENTE` (`CPF_Cliente`, `Nome`, `Email`, `Data_de_Nascimento`) VALUES
('11122233344', 'Ana Laura Silva', 'ana@email.com', '1990-05-14'),
('12312312399', 'Roberto Alves', 'roberto@email.com', '1993-09-30'),
('22233344455', 'Fernanda Lima', 'fernanda@email.com', '2001-07-19'),
('44455566677', 'Daniel Oliveira', 'daniel@email.com', '1979-12-01'),
('45645645688', 'Lucas Pereira', 'lucas@email.com', '1995-02-25'),
('55566677788', 'Carlos Costa', 'carlos@email.com', '1985-10-22'),
('78978978977', 'Juliana Castro', 'juliana@email.com', '1982-08-04'),
('98798798711', 'Camila Martins', 'camila@email.com', '1988-11-12'),
('99988877766', 'Beatriz Souza', 'beatriz@email.com', '1998-03-08');

CREATE TABLE `ENDERECO` (
  `Rotulo` varchar(30) NOT NULL,
  `CEP` char(8) NOT NULL,
  `Numero` varchar(10) NOT NULL,
  `Cidade_UF` varchar(100) NOT NULL,
  `CPF_Cliente` char(11) NOT NULL,
  `Logradouro` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `ENDERECO` (`Rotulo`, `CEP`, `Numero`, `Cidade_UF`, `CPF_Cliente`, `Logradouro`) VALUES
('Apto', '20040002', '156', 'Rio de Janeiro/RJ', '12312312399', 'Av. Rio Branco'),
('Casa', '25800000', '123', 'Três Rios/RJ', '11122233344', 'Rua das Flores'),
('Casa', '90010001', '800', 'Porto Alegre/RS', '22233344455', 'Av. Borges'),
('Casa', '80240031', '2000', 'Curitiba/PR', '45645645688', 'Av. Sete'),
('Casa', '01000000', '1000', 'São Paulo/SP', '55566677788', 'Av. Paulista'),
('Casa', '32210000', '55', 'Contagem/MG', '98798798711', 'Rua Tapajós'),
('Casa', '30140071', '500', 'Belo Horizonte/MG', '99988877766', 'Rua da Bahia'),
('Sítio', '80020310', '10', 'Curitiba/PR', '44455566677', 'Estr. da Prata'),
('Trabalho', '25810000', '500', 'Três Rios/RJ', '11122233344', 'Av. Rio Novo'),
('Trabalho', '90480000', '400', 'Porto Alegre/RS', '78978978977', 'Av. Carlos Gomes');

CREATE TABLE `ITEM_PEDIDO` (
  `Quantidade` int(11) NOT NULL,
  `Preco_Unitario` decimal(10,2) NOT NULL,
  `ID_Pedido` int(11) NOT NULL,
  `ID_Produto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `ITEM_PEDIDO` (`Quantidade`, `Preco_Unitario`, `ID_Pedido`, `ID_Produto`) VALUES
(1, 7299.00, 1001, 101),
(1, 15499.00, 1002, 201),
(1, 1099.00, 1002, 302),
(2, 2199.00, 1003, 301),
(1, 9599.00, 1004, 502),
(1, 3299.00, 1005, 501),
(1, 1799.00, 1006, 602),
(2, 2199.00, 1006, 605),
(1, 8199.00, 1007, 703),
(1, 10599.00, 1008, 202),
(1, 14599.00, 1008, 705),
(1, 3999.00, 1009, 601),
(3, 2599.00, 1010, 303),
(1, 7299.00, 1011, 101),
(1, 7299.00, 1012, 101),
(1, 7299.00, 1013, 101);

CREATE TABLE `MARCA` (
  `Nome_Marca` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `MARCA` (`Nome_Marca`) VALUES
('Apple'),
('Asus'),
('Dell'),
('Garmin'),
('JBL'),
('LG'),
('Samsung'),
('Sony');

CREATE TABLE `PEDIDO` (
  `ID_Pedido` int(11) NOT NULL,
  `Data_Compra` date NOT NULL,
  `Situacao` varchar(30) NOT NULL,
  `Rotulo` varchar(30) NOT NULL,
  `CPF_Cliente` char(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `PEDIDO` (`ID_Pedido`, `Data_Compra`, `Situacao`, `Rotulo`, `CPF_Cliente`) VALUES
(1001, '2026-11-01', 'Concluída', 'Casa', '11122233344'),
(1002, '2026-11-02', 'Enviado', 'Casa', '55566677788'),
(1003, '2026-11-03', 'Concluída', 'Casa', '99988877766'),
(1004, '2026-11-03', 'Pendente', 'Sítio', '44455566677'),
(1005, '2026-11-04', 'Concluída', 'Casa', '22233344455'),
(1006, '2026-11-04', 'Enviado', 'Apto', '12312312399'),
(1007, '2026-11-05', 'Concluída', 'Casa', '98798798711'),
(1008, '2026-11-05', 'Processando', 'Casa', '45645645688'),
(1009, '2026-11-06', 'Concluída', 'Trabalho', '78978978977'),
(1010, '2026-11-06', 'Pendente', 'Trabalho', '11122233344'),
(1011, '2026-11-24', 'Realizado', 'Casa', '11122233344'),
(1012, '2026-11-24', 'Realizado', 'Casa', '11122233344'),
(1013, '2026-11-24', 'Realizado', 'Casa', '11122233344');

CREATE TABLE `PRODUTO` (
  `ID_Produto` int(11) NOT NULL,
  `Nome_Produto` varchar(150) NOT NULL,
  `Preco` decimal(10,2) NOT NULL,
  `Estoque` int(11) NOT NULL,
  `Nome_Marca` varchar(100) NOT NULL,
  `Tipo_Produto` varchar(100) NOT NULL
) ;

INSERT INTO `PRODUTO` (`ID_Produto`, `Nome_Produto`, `Preco`, `Estoque`, `Nome_Marca`, `Tipo_Produto`) VALUES
(101, 'iPhone 15 Pro', 7299.00, 12, 'Apple', 'Smartphones'),
(102, 'iPhone 14', 4599.00, 20, 'Apple', 'Smartphones'),
(103, 'Galaxy S24 Ultra', 8199.00, 10, 'Samsung', 'Smartphones'),
(104, 'Galaxy Z Fold 5', 11999.00, 5, 'Samsung', 'Smartphones'),
(105, 'Zenfone 10', 3899.00, 8, 'Asus', 'Smartphones'),
(201, 'MacBook Pro M3', 15499.00, 8, 'Apple', 'Notebooks'),
(202, 'Dell XPS 13', 10599.00, 10, 'Dell', 'Notebooks'),
(203, 'ROG Zephyrus G14', 12999.00, 6, 'Asus', 'Notebooks'),
(204, 'LG Gram 15', 8599.00, 14, 'LG', 'Notebooks'),
(205, 'Dell Inspiron 15', 3499.00, 30, 'Dell', 'Notebooks'),
(301, 'AirPods Pro 2', 2199.00, 25, 'Apple', 'Áudio'),
(302, 'Galaxy Buds 2 Pro', 1099.00, 30, 'Samsung', 'Áudio'),
(303, 'Sony WH-1000XM5', 2599.00, 18, 'Sony', 'Áudio'),
(304, 'JBL Flip 6', 599.00, 40, 'JBL', 'Áudio'),
(305, 'Charge 5 Essential', 899.00, 28, 'JBL', 'Áudio'),
(501, 'Monitor UltraSharp 27\"', 3299.00, 12, 'Dell', 'Monitores'),
(502, 'Odyssey G9', 9599.00, 5, 'Samsung', 'Monitores'),
(503, 'UltraGear 27\" 144Hz', 1899.00, 18, 'LG', 'Monitores'),
(504, 'Pro Display XDR', 45999.00, 2, 'Apple', 'Monitores'),
(505, 'Smart Monitor M8', 2599.00, 15, 'Samsung', 'Monitores'),
(601, 'Apple Watch Series 9', 3999.00, 20, 'Apple', 'Smartwatches'),
(602, 'Galaxy Watch 6', 1799.00, 25, 'Samsung', 'Smartwatches'),
(603, 'Forerunner 265', 3599.00, 12, 'Garmin', 'Smartwatches'),
(604, 'Fenix 7 Pro', 6599.00, 7, 'Garmin', 'Smartwatches'),
(605, 'Apple Watch SE', 2199.00, 22, 'Apple', 'Smartwatches'),
(701, 'iPad Pro 12.9\"', 9599.00, 10, 'Apple', 'Tablets'),
(702, 'iPad Air 5', 5499.00, 15, 'Apple', 'Tablets'),
(703, 'Galaxy Tab S9 Ultra', 8199.00, 8, 'Samsung', 'Tablets'),
(704, 'Galaxy Tab A8', 1299.00, 35, 'Samsung', 'Tablets'),
(705, 'ROG Flow Z13', 14599.00, 4, 'Asus', 'Tablets');


ALTER TABLE `CATEGORIA`
  ADD PRIMARY KEY (`Tipo_Produto`);

ALTER TABLE `CLIENTE`
  ADD PRIMARY KEY (`CPF_Cliente`);

ALTER TABLE `ENDERECO`
  ADD PRIMARY KEY (`Rotulo`,`CPF_Cliente`),
  ADD KEY `CPF_Cliente` (`CPF_Cliente`);

ALTER TABLE `ITEM_PEDIDO`
  ADD PRIMARY KEY (`ID_Pedido`,`ID_Produto`),
  ADD KEY `ID_Produto` (`ID_Produto`);

ALTER TABLE `MARCA`
  ADD PRIMARY KEY (`Nome_Marca`);

ALTER TABLE `PEDIDO`
  ADD PRIMARY KEY (`ID_Pedido`),
  ADD KEY `CPF_Cliente` (`CPF_Cliente`),
  ADD KEY `Rotulo` (`Rotulo`,`CPF_Cliente`);

ALTER TABLE `PRODUTO`
  ADD PRIMARY KEY (`ID_Produto`),
  ADD KEY `Nome_Marca` (`Nome_Marca`),
  ADD KEY `Tipo_Produto` (`Tipo_Produto`);


ALTER TABLE `PEDIDO`
  MODIFY `ID_Pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1014;


ALTER TABLE `ENDERECO`
  ADD CONSTRAINT `ENDERECO_ibfk_1` FOREIGN KEY (`CPF_Cliente`) REFERENCES `CLIENTE` (`CPF_Cliente`);

ALTER TABLE `ITEM_PEDIDO`
  ADD CONSTRAINT `ITEM_PEDIDO_ibfk_1` FOREIGN KEY (`ID_Pedido`) REFERENCES `PEDIDO` (`ID_Pedido`),
  ADD CONSTRAINT `ITEM_PEDIDO_ibfk_2` FOREIGN KEY (`ID_Produto`) REFERENCES `PRODUTO` (`ID_Produto`);

ALTER TABLE `PEDIDO`
  ADD CONSTRAINT `PEDIDO_ibfk_1` FOREIGN KEY (`CPF_Cliente`) REFERENCES `CLIENTE` (`CPF_Cliente`),
  ADD CONSTRAINT `PEDIDO_ibfk_2` FOREIGN KEY (`Rotulo`,`CPF_Cliente`) REFERENCES `ENDERECO` (`Rotulo`, `CPF_Cliente`);

ALTER TABLE `PRODUTO`
  ADD CONSTRAINT `PRODUTO_ibfk_1` FOREIGN KEY (`Nome_Marca`) REFERENCES `MARCA` (`Nome_Marca`),
  ADD CONSTRAINT `PRODUTO_ibfk_2` FOREIGN KEY (`Tipo_Produto`) REFERENCES `CATEGORIA` (`Tipo_Produto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

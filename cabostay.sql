-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 29-Dez-2026 às 22:13
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `cabostay`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `administrador`
--

CREATE TABLE `administrador` (
  `id_admin` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `administrador`
--

INSERT INTO `administrador` (`id_admin`, `nome`, `email`, `senha`, `data_criacao`) VALUES
(1, 'Administrador CaboStay', 'admin@cabostay.cv', '$2y$10$wCjtPWzOCx2nf3N5TeY5yullmv3Ozi.ROrV9hN4wGyQS14MYPvPQK', '2026-12-23 02:47:57');

-- --------------------------------------------------------

--
-- Estrutura da tabela `alojamento`
--

CREATE TABLE `alojamento` (
  `id_alojamento` int(11) NOT NULL,
  `id_ilha` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `tipo` varchar(80) NOT NULL,
  `localidade` varchar(100) NOT NULL,
  `endereco` varchar(255) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `preco_indicativo` decimal(10,2) DEFAULT NULL,
  `contacto` varchar(60) DEFAULT NULL,
  `imagem_principal` varchar(255) DEFAULT NULL,
  `panorama_360` varchar(255) DEFAULT NULL,
  `imagem_360` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `alojamento`
--

INSERT INTO `alojamento` (`id_alojamento`, `id_ilha`, `nome`, `tipo`, `localidade`, `endereco`, `descricao`, `preco_indicativo`, `contacto`, `imagem_principal`, `panorama_360`, `imagem_360`) VALUES
(1, 1, 'Alojamento Demo Praia Centro', 'Apartamento', 'Praia', 'Morada demonstrativa - Praia', 'Registo ficticio para teste.', 6500.00, NULL, 'imagens/praia-centro.jpg', NULL, NULL),
(2, 1, 'Casa Demo Tarrafal', 'Casa de hospedes', 'Tarrafal', 'Morada demonstrativa - Tarrafal', 'Registo ficticio para teste.', 5500.00, NULL, 'imagens/casa-tarrafal.jpg', 'panoramas/tarrafal-demo.jpg', NULL),
(3, 1, 'Residencial Demo Assomada', 'Residencial', 'Assomada', 'Morada demonstrativa - Assomada', 'Registo ficticio para teste.', 4800.00, NULL, 'imagens/residencial-assomada.jpg', NULL, NULL),
(4, 1, 'Estadia Demo Cidade Velha', 'Quarto', 'Cidade Velha', 'Morada demonstrativa - Cidade Velha', 'Registo ficticio para teste.', 4200.00, NULL, 'imagens/cidade-velha.jpg', NULL, NULL),
(5, 1, 'Apartamento Demo Sao Domingos', 'Apartamento', 'Sao Domingos', 'Morada demonstrativa - Sao Domingos', 'Registo ficticio para teste.', 5000.00, NULL, 'imagens/sao-domingos.jpg', NULL, NULL),
(6, 1, 'Casa Demo Ribeira Grande', 'Casa de hospedes', 'Ribeira Grande de Santiago', 'Morada demonstrativa - Ribeira Grande', 'Registo ficticio para teste.', 5200.00, '', 'imagens/ribeira-grande.jpg', NULL, NULL),
(10, 1, 'fvgbh', 'Pensão', 'dncnsd', 'dnscs', 'vbv bgv', 567.00, '2345345', 'uploads/alojamentos/a2ed44c9f9e080eddb7969e72c75331f.jpg', NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `fotos_alojamento`
--

CREATE TABLE `fotos_alojamento` (
  `id_foto` int(11) NOT NULL,
  `id_alojamento` int(11) NOT NULL,
  `caminho_foto` varchar(255) NOT NULL,
  `data_upload` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `fotos_alojamento`
--

INSERT INTO `fotos_alojamento` (`id_foto`, `id_alojamento`, `caminho_foto`, `data_upload`) VALUES
(1, 10, 'uploads/alojamentos/01f8692120995fbc615c8f9bacc7469b.jpg', '2026-12-27 02:51:04');

-- --------------------------------------------------------

--
-- Estrutura da tabela `ilha`
--

CREATE TABLE `ilha` (
  `id_ilha` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `ilha`
--

INSERT INTO `ilha` (`id_ilha`, `nome`, `descricao`) VALUES
(1, 'Santiago', 'Ilha-piloto da prova de conceito CaboStay.');

-- --------------------------------------------------------

--
-- Estrutura da tabela `pedido_reserva`
--

CREATE TABLE `pedido_reserva` (
  `id_pedido` int(11) NOT NULL,
  `id_alojamento` int(11) NOT NULL,
  `nome_cliente` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(60) DEFAULT NULL,
  `data_entrada` date NOT NULL,
  `data_saida` date NOT NULL,
  `numero_hospedes` int(11) NOT NULL,
  `mensagem` text DEFAULT NULL,
  `estado` enum('Pendente','Aceite','Recusado') NOT NULL DEFAULT 'Pendente',
  `data_pedido` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Extraindo dados da tabela `pedido_reserva`
--

INSERT INTO `pedido_reserva` (`id_pedido`, `id_alojamento`, `nome_cliente`, `email`, `telefone`, `data_entrada`, `data_saida`, `numero_hospedes`, `mensagem`, `estado`, `data_pedido`) VALUES
(1, 1, 'Cliente de Teste', 'teste@example.com', '000000000', '2027-01-10', '2027-01-13', 2, 'Pedido demonstrativo para testar a gravacao na base de dados.', 'Aceite', '2026-12-23 00:57:30'),
(2, 1, 'marisia rodrigues alfredo', 'marisiarodrigues00@gmail.com', '23845543745', '2027-04-23', '2027-04-24', 2, 'jshdfhf', 'Aceite', '2026-12-23 02:27:27'),
(3, 10, 'hhnh', 'marisiarodrigues00@gmail.com', '34567', '2027-01-07', '2027-01-10', 1, 'asdrtghbvcdrth', 'Pendente', '2026-12-29 20:19:05');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices para tabela `alojamento`
--
ALTER TABLE `alojamento`
  ADD PRIMARY KEY (`id_alojamento`),
  ADD KEY `fk_alojamento_ilha` (`id_ilha`);

--
-- Índices para tabela `fotos_alojamento`
--
ALTER TABLE `fotos_alojamento`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `id_alojamento` (`id_alojamento`);

--
-- Índices para tabela `ilha`
--
ALTER TABLE `ilha`
  ADD PRIMARY KEY (`id_ilha`);

--
-- Índices para tabela `pedido_reserva`
--
ALTER TABLE `pedido_reserva`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `fk_pedido_alojamento` (`id_alojamento`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `administrador`
--
ALTER TABLE `administrador`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `alojamento`
--
ALTER TABLE `alojamento`
  MODIFY `id_alojamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `fotos_alojamento`
--
ALTER TABLE `fotos_alojamento`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `ilha`
--
ALTER TABLE `ilha`
  MODIFY `id_ilha` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `pedido_reserva`
--
ALTER TABLE `pedido_reserva`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `alojamento`
--
ALTER TABLE `alojamento`
  ADD CONSTRAINT `fk_alojamento_ilha` FOREIGN KEY (`id_ilha`) REFERENCES `ilha` (`id_ilha`) ON UPDATE CASCADE;

--
-- Limitadores para a tabela `fotos_alojamento`
--
ALTER TABLE `fotos_alojamento`
  ADD CONSTRAINT `fotos_alojamento_ibfk_1` FOREIGN KEY (`id_alojamento`) REFERENCES `alojamento` (`id_alojamento`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `pedido_reserva`
--
ALTER TABLE `pedido_reserva`
  ADD CONSTRAINT `fk_pedido_alojamento` FOREIGN KEY (`id_alojamento`) REFERENCES `alojamento` (`id_alojamento`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

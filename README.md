# AgendaPro

## Minha identificação

**Nome:** Joshua Dantas Santos
**Número:** 24

## Sobre o projeto

O AgendaPro é um sistema web desenvolvido para facilitar o gerenciamento e a organização de contatos pessoais e profissionais. A aplicação oferece uma interface intuitiva, recursos de gerenciamento de usuários e ferramentas de administração.

## Funcionalidades implementadas

Cadastro e autenticação de usuários.
Recuperação de senha.
Controle de acesso por níveis de usuário.
Ativação e desativação de contas pelo administrador.
Cadastro, edição, visualização e exclusão de contatos.
Organização dos contatos por categorias: Pessoal, Trabalho e Outros.
Inclusão de fotos e informações dos contatos.
Dashboard com informações gerais do sistema.
Gerenciamento de perfil.
Interface personalizada e responsiva.

## Tecnologias utilizadas

**PHP:** 8.4.27
**Laravel:** 12.74.0
**Composer:** 2.11.2
**MySQL**
HTML
CSS
JavaScript
Tailwind CSS
Vite
Git e GitHub

## Como executar o projeto

1. Clonar o repositórioAbra o terminal e execute:

bash
git clone https://github.com/jos23415/AgendaPro.git

2. Entrar na pasta do projeto

bash
cd AgendaPro

3. Instalar as dependências do PHP

bash
composer install

4. Configurar o ambienteCrie uma cópia do arquivo .env.example, utilizando o comando correspondente ao seu sistema operacional.

**Windows (PowerShell):**
powershell
Copy-Item .env.example .env

**Linux (Terminal):**

bash
cp .env.example .env
Configure o arquivo .env com os dados de conexão do banco de dados MySQL.

5. Gerar a chave da aplicação

bash
php artisan key:generate

 6. Criar as tabelas do banco de dados

bash
php artisan migrate

 7. Instalar as dependências do JavaScript

bash
npm install

8. Compilar os arquivos

bash
npm run build

9. Iniciar o servidor

bash
php artisan serve

Acesse o endereço indicado no terminal para utilizar a aplicação.## Observações
É necessário ter PHP 8.4 ou superior, Composer, MySQL, Node.js e NPM instalados.
No Windows, o MySQL e o PHP podem ser utilizados por meio do XAMPP.
No Linux, é necessário ter o PHP, MySQL e demais dependências instalados e configurados no sistema.

**Projeto AgendaPro — Desenvolvido com Laravel 12 e MySQL.**
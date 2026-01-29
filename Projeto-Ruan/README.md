# Sistema de Microserviços de Pedidos (Contexto RPA)

Este projeto consiste em uma arquitetura de microserviços desenvolvida em **Go**, utilizando **gRPC** para comunicação inter-serviços e **MySQL** para persistência de dados. O projeto foi estruturado seguindo o padrão de **Arquitetura Hexagonal** (Ports and Adapters).

## 🚀 Como Executar o Projeto

Siga os passos abaixo para subir todo o ambiente (Banco de Dados + 3 Microserviços) com apenas um comando através do Docker Compose.

### Pré-requisitos
* **Docker** e **Docker Compose** instalados.

### Passo a Passo
1.  Abra o terminal (Git Bash, PowerShell ou CMD) na raiz do projeto (`Projeto-Ruan`).
2.  Execute o comando de build e subida:
    ```bash
    docker-compose up --build
    ```
3.  Aguarde até que o log do MySQL (`mysql_db`) indique `ready for connections`. Os serviços estarão prontos para receber requisições assim que os logs dos microserviços pararem de subir.

---

## 🛠 Arquitetura e Componentes

| Serviço | Porta | Responsabilidade |
| :--- | :--- | :--- |
| **Order Service** | `3000` | Orquestra o pedido, valida estoque e persiste dados no banco `order`. |
| **Payment Service** | `3001` | Processa pagamentos (limite de 1000) e persiste no banco `payment`. |
| **Shipping Service** | `3002` | Calcula o prazo de entrega com base na quantidade de itens. |
| **MySQL** | `3307` | Banco de dados relacional para todos os serviços. |

### 🧬 Fluxo de um Pedido
1.  O cliente envia uma chamada gRPC para o **Order Service**.
2.  O Order valida a existência do produto na tabela `products`.
3.  O Order chama o **Payment Service** de forma síncrona. Se aprovado, o status muda para `Paid`.
4.  Após o pagamento, o Order chama o **Shipping Service** para calcular o prazo de entrega.
5.  O status final e o prazo de entrega são consolidados no banco de dados.

---

## 🧪 Como Testar

### 1. Script de Teste (Python)
Utilize o script `client.py` incluído na raiz para realizar uma chamada gRPC de teste:
```bash
python client.py



2. Validação no Banco de Dados
Para verificar se os dados foram persistidos e os status atualizados corretamente nos containers, utilize:


# Acessar o console do banco de dados
docker exec -it mysql_db mysql -u root -pminhasenha

# No console MySQL, execute as queries:
USE `order`; SELECT * FROM orders;
USE `payment`; SELECT * FROM payments;
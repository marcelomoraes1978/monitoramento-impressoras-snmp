# 🖨️ Monitoramento Automatizado de Impressoras (SNMP + PowerShell + n8n)

Este projeto resolve um desafio comum em equipes de suporte de TI: o monitoramento centralizado e eficiente de dezenas de impressoras espalhadas por múltiplos setores corporativos. 

Através de uma arquitetura leve, o projeto coleta níveis de toner, contagem de páginas e status de erro via protocolo SNMP, integrando tudo em um dashboard dinâmico e relatórios automatizados.

## 🛠️ Tecnologias Utilizadas
* **PowerShell:** Criação de uma API HTTP local que executa consultas SNMP (`snmpget`/`snmpwalk`).
* **n8n:** Orquestração do fluxo de dados e automação de processos.
* **JavaScript / HTML / CSS:** Tratamento de dados e renderização do dashboard interativo.

## 📐 Arquitetura do Projeto
1. **Coleta Local:** O script `server.ps1` cria um listener HTTP na porta `8090` que recebe requisições com o IP da impressora e faz a varredura SNMP na rede interna.
2. **Automação (n8n):** O workflow do n8n consome a lista de dispositivos, faz as requisições para a API em PowerShell de forma paralela e processa as respostas JSON.
3. **Entrega de Valor:** O fluxo gera duas saídas:
   * Um dashboard web renderizado em tempo real com busca textual e divisão por setores.
   * Uma planilha CSV formatada para auditoria do contador de páginas e insumos.

## ⚠️ Nota de Segurança e Privacidade (LGPD)
Para fins de portfólio, demonstração em vídeo e conformidade com as políticas de segurança de dados, **todos os endereços IP, nomes de servidores e setores exibidos no código e nas mídias de divulgação são puramente fictícios**.

## 🚀 Como Executar
1. Configure suas impressoras com a community string `public` (ou ajuste nos scripts).
2. Execute o `server.ps1` no servidor local para iniciar a API.
3. Importe o arquivo JSON da pasta `n8n-workflow` na sua instância do n8n.

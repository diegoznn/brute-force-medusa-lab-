# Simulação de Ataques de Força Bruta com Kali Linux e Medusa

> **Aviso Legal:** Este projeto foi desenvolvido exclusivamente para fins educacionais e de auditoria de segurança em um ambiente de laboratório isolado e controlado. Não utilize as técnicas ou ferramentas aqui descritas contra sistemas sem autorização prévia e explícita.

## 1. Visão Geral

Este repositório documenta a execução prática de testes de intrusão focados em **ataques de força bruta (Brute Force)** e **Password Spraying** utilizando a ferramenta **Medusa** no **Kali Linux** contra ambientes propositalmente vulneráveis (**Metasploitable 2** e **DVWA**).

O objetivo é analisar o comportamento desses vetores de ataque em diferentes protocolos de rede (FTP, HTTP e SMB), validar falhas de controle de acesso e propor contramedidas defensivas aplicáveis a ambientes corporativos.

---

## 2. Arquitetura do Laboratório

O ambiente foi virtualizado utilizando o **Oracle VirtualBox** configurado em modo **Rede Interna / Host-Only**, garantindo o isolamento completo em relação à rede externa.

| Máquina Virtual | Sistema Operacional | Função | Endereço IP |
| :--- | :--- | :--- | :--- |
| **Atacante** | Kali Linux | Execução de reconhecimento e testes de intrusão | `192.168.56.101` |
| **Alvo** | Metasploitable 2 | Servidor vulnerável (FTP, SMB, DVWA) | `192.168.56.102` |

---

## 3. Reconhecimento Inicial

Antes da execução dos testes de autenticação, realizou-se o mapeamento de portas e identificação de versões de serviços ativos no alvo por meio do **Nmap**:

```bash
nmap -sV -p 21,80,139,445 192.168.56.102

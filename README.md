# 🚦 Semáforo — Máquina de Estados Finitos em VHDL

Implementação de um **semáforo temporizado** usando FSM (Finite State Machine) do tipo **Moore** em VHDL, simulado no EDA Playground com GHDL.

---

## 📐 Diagrama de Estados

```
         rst
          │
          ▼
    ┌─────────────┐
    │   VERMELHO  │◄──────────────┐
    │  (3 ciclos) │               │
    └──────┬──────┘               │
           │ contador >= 2        │
           ▼                      │
    ┌─────────────┐               │
    │    VERDE    │               │
    │  (3 ciclos) │               │
    └──────┬──────┘               │
           │ contador >= 2        │
           ▼                      │
    ┌─────────────┐               │
    │   AMARELO   │───────────────┘
    │  (1 ciclo)  │  contador >= 0
    └─────────────┘
```

## ⏱️ Temporização

| Estado    | Duração   | Saída Ativa |
|-----------|-----------|-------------|
| VERMELHO  | 3 ciclos  | `vermelho = '1'` |
| VERDE     | 3 ciclos  | `verde = '1'`    |
| AMARELO   | 1 ciclo   | `amarelo = '1'`  |

---

## 🗂️ Arquitetura (Moore FSM)

O projeto é dividido em **3 processos separados**, seguindo boas práticas de design digital:

| Processo       | Tipo         | Função                              |
|----------------|--------------|-------------------------------------|
| `proc_estado`  | Sequencial   | Registra estado atual + contador    |
| `proc_prox`    | Combinacional| Calcula próximo estado              |
| `proc_saida`   | Combinacional| Define saídas baseado no estado     |

> **Moore FSM**: as saídas dependem **apenas do estado atual**, não das entradas — padrão mais seguro e previsível.

---

## 🚀 Como simular no EDA Playground

1. Acesse [edaplayground.com](https://edaplayground.com) e crie uma conta gratuita
2. Clique em **"New Playground"**
3. Configure:
   - **Language**: VHDL
   - **Simulator**: GHDL
   - Marque **"Open EPWave after run"** para ver o waveform
4. Cole `semaforo.vhd` no painel **Design**
5. Cole `tb_semaforo.vhd` no painel **Testbench**
6. Clique em **Run** ▶️

### Saída esperada no console
```
=== INICIANDO SIMULACAO DO SEMAFORO ===
Reset liberado - esperando estado VERMELHO
>> ESTADO: VERMELHO
>> ESTADO: VERMELHO
>> ESTADO: VERMELHO
>> ESTADO: VERDE
>> ESTADO: VERDE
>> ESTADO: VERDE
>> ESTADO: AMARELO
>> ESTADO: VERMELHO
...
=== SIMULACAO CONCLUIDA ===
```

---

## 📁 Estrutura do projeto

```
vhdl-semaforo/
├── semaforo.vhd      # Entidade principal (FSM)
├── tb_semaforo.vhd   # Testbench com monitor e estímulos
└── README.md         # Este arquivo
```

---

## 🧠 Conceitos abordados

- **FSM tipo Moore** — saídas dependem só do estado
- **Processos separados** — boas práticas de código VHDL sintetizável
- **Reset assíncrono** — via sinal `rst`
- **Testbench completo** — gerador de clock, estímulos e monitor de saída
- **`report`** — log de simulação para depuração

---

## 👤 Autor

**Caio Blanco Schaidhauer**

- GitHub: [@CaioBlanco](https://github.com/CaioBlanco)
- LinkedIn: [caio-blanco-501267253](https://www.linkedin.com/in/caio-blanco-501267253/)

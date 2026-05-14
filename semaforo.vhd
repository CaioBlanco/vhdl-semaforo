-- ============================================================
-- semaforo.vhd - Máquina de Estados Finitos (FSM)
-- Autor: Caio Blanco Schaidhauer
-- Ferramenta: EDA Playground (GHDL)
--
-- Descrição:
--   Implementação de um semáforo temporizado usando FSM
--   do tipo Moore em VHDL. As saídas dependem apenas do
--   estado atual, não das entradas (característica Moore).
--
-- Temporização:
--   VERMELHO : 3 ciclos de clock
--   VERDE    : 3 ciclos de clock
--   AMARELO  : 1 ciclo  de clock
--
-- Entradas:
--   clk  : clock do sistema
--   rst  : reset assíncrono (ativo em '1')
--
-- Saídas:
--   verde, amarelo, vermelho : LEDs do semáforo
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity semaforo is
    port (
        clk      : in  STD_LOGIC;   -- Clock do sistema
        rst      : in  STD_LOGIC;   -- Reset assíncrono ativo alto
        verde    : out STD_LOGIC;   -- Saída LED verde
        amarelo  : out STD_LOGIC;   -- Saída LED amarelo
        vermelho : out STD_LOGIC    -- Saída LED vermelho
    );
end entity semaforo;

architecture FSM of semaforo is

    -- Definição dos estados possíveis da FSM
    type estado_t is (S_VERDE, S_AMARELO, S_VERMELHO);

    -- Registrador de estado atual (inicia em VERMELHO por segurança)
    signal estado : estado_t := S_VERMELHO;

    -- Contador de ciclos dentro de cada estado
    signal contador : integer := 0;

begin

    -- --------------------------------------------------------
    -- Processo principal: sequencial sensível ao clock e reset
    -- Implementa a FSM completa com temporização por contador
    -- --------------------------------------------------------
    process(clk, rst)
    begin
        -- Reset assíncrono: volta ao estado seguro (VERMELHO)
        if rst = '1' then
            estado   <= S_VERMELHO;
            contador <= 0;

        -- Lógica síncrona: atualiza estado a cada borda de subida
        elsif rising_edge(clk) then
            case estado is

                -- Estado VERMELHO: permanece por 3 ciclos (contador 0,1,2)
                when S_VERMELHO =>
                    if contador = 2 then
                        estado   <= S_VERDE;   -- Transição para VERDE
                        contador <= 0;         -- Reinicia contador
                    else
                        contador <= contador + 1;
                    end if;

                -- Estado VERDE: permanece por 3 ciclos (contador 0,1,2)
                when S_VERDE =>
                    if contador = 2 then
                        estado   <= S_AMARELO; -- Transição para AMARELO
                        contador <= 0;
                    else
                        contador <= contador + 1;
                    end if;

                -- Estado AMARELO: permanece por apenas 1 ciclo
                when S_AMARELO =>
                    estado   <= S_VERMELHO;    -- Transição imediata para VERMELHO
                    contador <= 0;

            end case;
        end if;
    end process;

    -- --------------------------------------------------------
    -- Saídas combinacionais (Moore FSM):
    -- Cada LED acende apenas quando o estado correspondente
    -- está ativo; os demais ficam apagados.
    -- --------------------------------------------------------
    verde    <= '1' when estado = S_VERDE    else '0';
    amarelo  <= '1' when estado = S_AMARELO  else '0';
    vermelho <= '1' when estado = S_VERMELHO else '0';

end architecture FSM;

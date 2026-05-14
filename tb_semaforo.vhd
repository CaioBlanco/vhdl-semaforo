-- ============================================================
-- tb_semaforo.vhd - Testbench do Semáforo FSM
-- Autor: Caio Blanco Schaidhauer
-- Ferramenta: EDA Playground (GHDL)
--
-- Descrição:
--   Testbench para verificar o funcionamento da FSM do
--   semáforo. Gera clock, aplica reset inicial e monitora
--   as saídas imprimindo o estado atual no console.
--   A simulação termina automaticamente em 500 ns.
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_semaforo is
end entity tb_semaforo;

architecture sim of tb_semaforo is

    -- Sinais de estímulo
    signal clk      : STD_LOGIC := '0';
    signal rst      : STD_LOGIC := '1';  -- Começa em reset

    -- Sinais de observação das saídas
    signal verde    : STD_LOGIC;
    signal amarelo  : STD_LOGIC;
    signal vermelho : STD_LOGIC;

    -- Período do clock: 10 ns → frequência de 100 MHz
    constant CLK_PERIOD : time := 10 ns;

    -- Declaração do componente a ser testado (DUT)
    component semaforo is
        port (
            clk      : in  STD_LOGIC;
            rst      : in  STD_LOGIC;
            verde    : out STD_LOGIC;
            amarelo  : out STD_LOGIC;
            vermelho : out STD_LOGIC
        );
    end component;

begin

    -- Instância do DUT (Device Under Test)
    DUT: semaforo port map (
        clk      => clk,
        rst      => rst,
        verde    => verde,
        amarelo  => amarelo,
        vermelho => vermelho
    );

    -- --------------------------------------------------------
    -- Gerador de clock: oscila entre '0' e '1' até 500 ns,
    -- depois para (wait) para encerrar a simulação
    -- --------------------------------------------------------
    process
    begin
        if now < 500 ns then
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        else
            wait;  -- Encerra o processo de clock → simulação termina
        end if;
    end process;

    -- --------------------------------------------------------
    -- Gerador de estímulos:
    --   1. Mantém reset por 20 ns (2 ciclos de clock)
    --   2. Libera reset e deixa a FSM rodar livremente
    --   3. Imprime mensagem de conclusão ao final
    -- --------------------------------------------------------
    process
    begin
        rst <= '1';           -- Ativa reset
        wait for 20 ns;
        rst <= '0';           -- Libera reset → FSM começa a operar
        wait for 480 ns;
        report "Simulacao concluida!";
        wait;
    end process;

    -- --------------------------------------------------------
    -- Monitor de estados:
    --   A cada borda de subida do clock (fora do reset),
    --   imprime no console qual LED está aceso
    -- --------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) and rst = '0' then
            if verde = '1' then
                report "VERDE";
            elsif amarelo = '1' then
                report "AMARELO";
            elsif vermelho = '1' then
                report "VERMELHO";
            end if;
        end if;
    end process;

end architecture sim;

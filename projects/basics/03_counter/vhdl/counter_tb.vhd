library ieee;
use ieee.std_logic_1164.all;

entity counter_tb is
end entity counter_tb;

architecture sim of counter_tb is
    signal clk  : std_logic := '0';
    signal rst  : std_logic := '1';
    signal en   : std_logic := '0';
    signal up   : std_logic := '1';
    signal q    : std_logic_vector(3 downto 0);
    signal done : boolean := false;
begin
    dut : entity work.counter
        port map (clk => clk, rst => rst, en => en, up => up, q => q);

    clk <= not clk after 5 ns when not done else '0';   -- 10 ns period, stops when done

    stimulus : process
    begin
        wait for 12 ns;
        rst <= '0';
        en  <= '1';
        wait for 200 ns;
        up  <= '0';                -- count down for a while
        wait for 100 ns;
        en  <= '0';                -- hold
        wait for 30 ns;
        done <= true;
        wait;                      -- suspend forever
    end process;
end architecture sim;


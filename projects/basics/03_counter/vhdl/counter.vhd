library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter is
    port (
        clk : in  std_logic;
        rst : in  std_logic;                     -- synchronous, active high
        en  : in  std_logic;
        up  : in  std_logic;                     -- '1' = count up, '0' = count down
        q   : out std_logic_vector(3 downto 0)
    );
end entity counter;

architecture behavioral of counter is
    signal cnt : unsigned(3 downto 0);
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cnt <= (others => '0');
            elsif en = '1' then
                if up = '1' then
                    cnt <= cnt + 1;
                else
                    cnt <= cnt - 1;
                end if;
            end if;
        end if;
    end process;

    q <= std_logic_vector(cnt);
end architecture behavioral;

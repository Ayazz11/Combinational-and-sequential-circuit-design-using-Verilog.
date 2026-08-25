library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity ALU_2 is
    port(
    inp_A: in signed(1 downto 0);
    inp_B: in signed(1 downto 0);
    sel: in std_logic_vector(1 downto 0);
    out_ALU: out signed(1 downto 0));
end ALU_2;

architecture Behavioral of ALU_2 is
    begin
    process(sel)
    begin
    case sel is
        when "00" => out_ALU <= inp_A and inp_B;
        when "01" => out_ALU <= inp_A or inp_B;
        when "10" => out_ALU <= inp_A xor inp_B;
        when "11" => 
        if(inp_A>inp_B) then
        out_ALU <= "10";
        elsif(inp_A=inp_B) then
        out_ALU <= "11";
        else
        out_ALU <= "01";
        end if;
        end case;
    end process;
end Behavioral;
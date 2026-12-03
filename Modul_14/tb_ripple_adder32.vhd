library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ripple_adder32 is
end tb_ripple_adder32;

architecture sim of tb_ripple_adder32 is

    signal a, b, s : std_logic_vector(31 downto 0) := (others => '0');
    signal cin     : std_logic := '0';
    signal cout    : std_logic;

begin

    UUT32 : entity work.ripple_adder_n
        generic map (N => 32)
        port map (a => a, b => b, cin => cin, sum => s, cout => cout);

    stim : process
        variable expected : unsigned(32 downto 0);
        variable va, vb   : unsigned(31 downto 0);
        variable vc       : std_logic;

        procedure test(
            xa : unsigned(31 downto 0);
            xb : unsigned(31 downto 0);
            xc : std_logic;
            id : integer
        ) is
        begin
            a   <= std_logic_vector(xa);
            b   <= std_logic_vector(xb);
            cin <= xc;
            wait for 10 ns;
            expected := ('0' & xa) + ('0' & xb);
            if xc = '1' then
                expected := expected + 1;
            end if;
            assert (cout & s) = std_logic_vector(expected)
                report "N=32 SALAH pada kasus " & integer'image(id)
                severity error;
        end procedure;

    begin
        -- Kasus tertentu
        test(x"00000000", x"00000000", '0', 1);   -- 0 + 0
        test(x"00000001", x"00000001", '0', 2);   -- 1 + 1
        test(x"12345678", x"9ABCDEF0", '0', 3);   -- nilai acak
        test(x"80000000", x"80000000", '0', 4);   -- carry dari bit paling atas
        test(x"FFFFFFFF", x"00000000", '1', 5);   -- carry merambat 32 bit
        test(x"FFFFFFFF", x"FFFFFFFF", '1', 6);   -- nilai maksimum
        test(x"A5A5A5A5", x"5A5A5A5A", '1', 7);   -- pola selang-seling

        -- Sampel beruntun
        for i in 1 to 50 loop
            va := to_unsigned(i * 40503171, 32);
            vb := to_unsigned(i * 21474836, 32);
            if (i mod 2) = 1 then vc := '1'; else vc := '0'; end if;
            test(va, vb, vc, 100 + i);
        end loop;

        report "SIMULASI N=32 SELESAI - jika tidak ada error, semua lolos";
        wait;
    end process;

end sim;
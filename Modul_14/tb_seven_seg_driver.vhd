library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture sim of tb_seven_seg_driver is

    signal clk     : std_logic := '0';
    signal data_in : std_logic_vector(15 downto 0) := x"1234";
    signal seg     : std_logic_vector(6 downto 0);
    signal dp      : std_logic;
    signal an      : std_logic_vector(3 downto 0);

begin

    UUT : entity work.seven_seg_driver
        port map (
            clk     => clk,
            data_in => data_in,
            seg     => seg,
            dp      => dp,
            an      => an
        );

    -- Clock 100 MHz
    clk <= not clk after 5 ns;

    stim : process
    begin
        -- Digit 0 (paling kanan) = 4
        wait for 50 us;
        assert (an = "1110" and seg = "0011001")
            report "Digit 0 SALAH" severity error;

        -- Digit 1 = 3
        wait for 1 ms;
        assert (an = "1101" and seg = "0110000")
            report "Digit 1 SALAH" severity error;

        -- Digit 2 = 2
        wait for 1 ms;
        assert (an = "1011" and seg = "0100100")
            report "Digit 2 SALAH" severity error;

        -- Digit 3 = 1
        wait for 1 ms;
        assert (an = "0111" and seg = "1111001")
            report "Digit 3 SALAH" severity error;

        -- Ganti data: 9, A(tidak valid), 5, 7
        data_in <= x"9A57";
        wait for 4 ms;

        report "SIMULASI SELESAI - jika tidak ada error, semua lolos";
        wait;
    end process;

end sim;
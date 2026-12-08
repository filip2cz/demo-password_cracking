{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  # Dependencies needed for the demonstration
  buildInputs = with pkgs; [
    hashcat
    john
  ];

  # Command executed upon entering nix-shell
  shellHook = ''
    # Remove existing potfiles to reset cracked hashes history
    rm -f ~/.local/share/hashcat/hashcat.potfile ~/.hashcat/hashcat.potfile ~/.john/john.pot 2>/dev/null

    echo "=========================================================="
    echo " Demo prostředí pro prolamování hesel"
    echo "=========================================================="
    echo ""
    echo "   Hashcat:"
    echo "   hashcat -m 0 --username hashes.txt wordlist.txt"
    echo ""
    echo "   John the Ripper:"
    echo "   john --format=Raw-MD5 --wordlist=wordlist.txt hashes.txt"
    echo "=========================================================="
  '';
}
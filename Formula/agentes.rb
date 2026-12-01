class Agentes < Formula
  desc "Instalador e atualizador da frota de agentes da PKI Tecnologia"
  homepage "https://github.com/pkitecnologia/homebrew-tap"
  url "https://github.com/pkitecnologia/homebrew-tap/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "9af0b0735eca95e873a1bfa9714c431f0407c97a826967859f4259abe0989b19"
  license :cannot_represent

  depends_on "bash"
  depends_on "gh"
  depends_on "git"
  depends_on "herdr"
  depends_on "jq"
  depends_on "netdefense-io/tap/ndcli"

  def install
    bin.install "bin/agentes", "bin/pki"
  end

  def caveats
    <<~EOS
      Para instalar ou atualizar a frota de agentes, rode:
        agentes instalar
      Depois, numa aba nova do Herdr (ou após hash -r), abra o maestro:
        pki
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentes --versao")
  end
end

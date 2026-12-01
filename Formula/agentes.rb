class Agentes < Formula
  desc "Instalador e atualizador da frota de agentes da PKI Tecnologia"
  homepage "https://github.com/pkitecnologia/homebrew-tap"
  url "https://github.com/pkitecnologia/homebrew-tap/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "d9373bbd1813feaa282e3bc395cdf014c7843d1cb6a6879a721431752b34a553"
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

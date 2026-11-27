class Agentes < Formula
  desc "Instalador e atualizador da frota de agentes da PKI Tecnologia"
  homepage "https://github.com/pkitecnologia/homebrew-tap"
  url "https://github.com/pkitecnologia/homebrew-tap/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "aa3ae221778fe8dd7045499d03bd13674c7449be256fb5202d986c35cce619c8"
  license :cannot_represent

  depends_on "gh"
  depends_on "git"
  depends_on "herdr"
  depends_on "jq"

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

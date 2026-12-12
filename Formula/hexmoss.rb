# Engine source code: GNU AGPL-3.0-only (see LICENSE).
# Bundled official Core Atlas pixel art & branding: proprietary copyright (see ASSETS_LICENSE.md).
class Hexmoss < Formula
  desc "AI-era cyberpunk-naturalist digital creature atlas & terminal companion CLI"
  homepage "https://github.com/1vk3y/hexmoss"
  version "0.8.0"
  license "AGPL-3.0-only"

  on_macos do
    url "https://github.com/1vk3y/hexmoss/releases/download/v0.8.0/hexmoss_0.8.0_darwin_universal.tar.gz"
    sha256 "622140878fbac159660a26fc8e655629ec7c5248fcb96bd9af5c5f48da08de20"
  end

  def install
    bin.install "hexmoss"
    prefix.install "LICENSE", "ASSETS_LICENSE.md", "NOTICE", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      To wire your AI coding CLI hooks:
        hexmoss init agy       # or: claude | codex | gemini | opencode
        hexmoss start          # choose your starter or adopt a Mystery Egg

      For the native macOS menu-bar overlay app (zero split panes):
        brew install --cask 1vk3y/hexmoss/hexmoss-app

      Licensing: engine source is AGPL-3.0-only; embedded official Core Atlas art
      is governed by ASSETS_LICENSE.md (installed in #{opt_prefix}).
    EOS
  end

  test do
    assert_match "hexmoss", shell_output("#{bin}/hexmoss --version")
    assert_match "astra", shell_output("#{bin}/hexmoss list")
  end
end

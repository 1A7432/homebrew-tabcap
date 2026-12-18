# typed: strict
# frozen_string_literal: true

# Homebrew formula for tabcap, generated: do not edit in the tap. The source is the template
# packaging/homebrew/tabcap.rb in https://github.com/1A7432/tabcap; scripts/homebrew-formula.ts
# fills the version and checksums from a release's SHA256SUMS, and .github/workflows/homebrew.yml
# pushes the result here for every published release (`brew install 1A7432/tabcap/tabcap`).
# Built targets: macOS arm64, Linux x64 and arm64 (no Intel macOS build).
class Tabcap < Formula
  desc "Browser for AI agents: background tabs, a11y-tree refs, recorded traffic"
  homepage "https://github.com/1A7432/tabcap"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/1A7432/tabcap/releases/download/v1.2.0/tabcap-v1.2.0-darwin-arm64.tar.gz"
      sha256 "aeff318b0e3bd896aaee25c866c5b3b4014e12565eb3cb661e3c6689509f5a2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1A7432/tabcap/releases/download/v1.2.0/tabcap-v1.2.0-linux-x64.tar.gz"
      sha256 "84a61ee578d87734a55bcc2add8d1cce45003df494521ec041b24ebcd5876275"
    end
    on_arm do
      url "https://github.com/1A7432/tabcap/releases/download/v1.2.0/tabcap-v1.2.0-linux-arm64.tar.gz"
      sha256 "532afd551fb4ed98fb327ca6dcb2d1c0a267e41ffcb58d3a4d2f3f763ab5cd92"
    end
  end

  def install
    bin.install "tabcap"
    (pkgshare/"skills").install "skills/tabcap"
    (pkgshare/"templates").install Dir["templates/*"]
    doc.install "README.md", "README.zh-CN.md"
  end

  def caveats
    <<~EOS
      Run `tabcap setup` once to download Chrome for Testing; `tabcap update` runs
      `brew upgrade tabcap` later.
      The agent skill is in #{opt_pkgshare}/skills/tabcap: copy it to
      ~/.claude/skills/tabcap (Claude Code) or your agent's skills directory.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tabcap --version")
  end
end

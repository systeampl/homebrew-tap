# typed: false
# frozen_string_literal: true

# Formula for the SysChecks CLI: https://github.com/systeampl/syschecks-cli
class Syschecks < Formula
  desc "Operational CLI for SysChecks uptime monitoring, on-call and incidents"
  homepage "https://syschecks.com/docs/cli"
  version "0.6.0"

  on_macos do
    on_intel do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.6.0/syschecks_0.6.0_darwin_amd64.tar.gz"
      sha256 "8c22074074894d17b2fecc2060bddbcc52da6939830fb9671f583f77b958356b"
    end
    on_arm do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.6.0/syschecks_0.6.0_darwin_arm64.tar.gz"
      sha256 "beb420468c734f998159b3451082401bbe3e833e644f463d048b00e61b8fa84a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.6.0/syschecks_0.6.0_linux_amd64.tar.gz"
      sha256 "e647d5d505e6a36bed3adede784bdc81a488971ecda6d9cb5b6ac19933576c92"
    end
    on_arm do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.6.0/syschecks_0.6.0_linux_arm64.tar.gz"
      sha256 "bf825301d9977f50f5da37390ab23bd4855a158e4b5ab921aa365c8e1bf81b18"
    end
  end

  def install
    bin.install "syschecks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syschecks --version")
  end
end

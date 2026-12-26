# typed: false
# frozen_string_literal: true

# Formula for the SysChecks CLI: https://github.com/systeampl/syschecks-cli
class Syschecks < Formula
  desc "Operational CLI for SysChecks uptime monitoring, on-call and incidents"
  homepage "https://syschecks.com/docs/cli"
  version "0.7.0"

  on_macos do
    on_intel do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.7.0/syschecks_0.7.0_darwin_amd64.tar.gz"
      sha256 "53ab7865d6ceda6266ff2f564d8ee1e7eae98f8ec25411b1908fe2ef8321261e"
    end
    on_arm do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.7.0/syschecks_0.7.0_darwin_arm64.tar.gz"
      sha256 "a57baa4eb865627b65514632dd259c9098dcff06f3a58e6f708873a24098fefe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.7.0/syschecks_0.7.0_linux_amd64.tar.gz"
      sha256 "422e6b4cf0680102ddc0c32e8f334269dc37f360652e18703dd452c3eaa1c806"
    end
    on_arm do
      url "https://github.com/systeampl/syschecks-cli/releases/download/v0.7.0/syschecks_0.7.0_linux_arm64.tar.gz"
      sha256 "6b3c3399ef291ac3eafe02e83bd7da2ec54071f78af6d3779fbf9569baee4347"
    end
  end

  def install
    bin.install "syschecks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syschecks --version")
  end
end

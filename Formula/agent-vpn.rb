class AgentVpn < Formula
  desc "VPN CLI for AI agents: debug CDNs and test latency worldwide via WireGuard"
  homepage "https://github.com/matiasvillaverde/agent-vpn"
  url "https://github.com/matiasvillaverde/agent-vpn/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3db809e0c3334a9a4e33b9d866eedd2f15a00ffd44cda175a10d87664e9b6627"
  license "MIT"

  depends_on "rust" => :build
  depends_on "wireguard-tools"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vpn --version")
  end
end

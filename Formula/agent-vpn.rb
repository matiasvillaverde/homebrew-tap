class AgentVpn < Formula
  desc "VPN CLI for AI agents: debug CDNs and test latency worldwide via WireGuard"
  homepage "https://github.com/matiasvillaverde/agent-vpn"
  url "https://github.com/matiasvillaverde/agent-vpn/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "16d0a391b5ddabf682272ff7a88e4aaba0ef5dd27b4a578f55bcf7123e6fba56"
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

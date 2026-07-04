class AgentVpn < Formula
  desc "VPN CLI for AI agents: debug CDNs and test latency worldwide via WireGuard"
  homepage "https://github.com/matiasvillaverde/agent-vpn"
  url "https://github.com/matiasvillaverde/agent-vpn/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "e9d5bde2d189a370af8370d85b958ba0d0dc599ce0339dcc4a6a49f7a3f1ca78"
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

class AgentInfra < Formula
  desc "Bootstrap tool for AI multi-tool collaboration infrastructure"
  homepage "https://github.com/fitlab-ai/agent-infra"
  url "https://registry.npmjs.org/@fitlab-ai/agent-infra/-/agent-infra-0.14.0.tgz"
  sha256 "427c800d9d3e4cfd38ea9792907569f9b136fdb29ae58e1615a9549bbe89469b"
  license "MIT"
  bottle do
    root_url "https://github.com/fitlab-ai/agent-infra/releases/download/v0.14.0"
    sha256 cellar: :any, arm64_golden_gate: "e1e284d18140e795d7e06a60e0d60df15506a233fc281c47a75fb75003992477"
    sha256 cellar: :any, arm64_tahoe:       "ee11ab10e2466bb4070dd8c438bf7ae6c49ba4e03f58cc35aa1a3f95014699fe"
    sha256 cellar: :any, arm64_sequoia:     "b22557e1a15c85b1549896095506622641f8561fdc395c8d71cbe5ecf1ad578d"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-infra version")
  end
end

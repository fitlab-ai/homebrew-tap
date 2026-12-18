class AgentInfra < Formula
  desc "Bootstrap tool for AI multi-tool collaboration infrastructure"
  homepage "https://github.com/fitlab-ai/agent-infra"
  url "https://registry.npmjs.org/@fitlab-ai/agent-infra/-/agent-infra-0.13.1.tgz"
  sha256 "59938d3fa032042bca9b57402d1000843659473c30fa26cb67bc77758cde0edf"
  license "MIT"
  bottle do
    root_url "https://github.com/fitlab-ai/agent-infra/releases/download/v0.13.1"
    sha256 cellar: :any, arm64_golden_gate: "1b224f059f1a417c892997a14a9b70e15b270c930999b353fc69a0d362395941"
    sha256 cellar: :any, arm64_tahoe:       "d3dbc7c891558f729c6528f80ff81e2e259112425c334a5a05204996cf99ef17"
    sha256 cellar: :any, arm64_sequoia:     "b41062eb0ede683e360683cff9c0dca0cdf7bfbe77e21c0f6f984beb9584af74"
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

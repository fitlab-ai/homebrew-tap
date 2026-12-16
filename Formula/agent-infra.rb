class AgentInfra < Formula
  desc "Bootstrap tool for AI multi-tool collaboration infrastructure"
  homepage "https://github.com/fitlab-ai/agent-infra"
  url "https://registry.npmjs.org/@fitlab-ai/agent-infra/-/agent-infra-0.13.0.tgz"
  sha256 "7fc6e05ee0de649c066451999342dd074fcdcd09a5df49bf60bea17a8810eda6"
  license "MIT"
  bottle do
    root_url "https://github.com/fitlab-ai/agent-infra/releases/download/v0.13.0"
    sha256 cellar: :any, arm64_golden_gate: "fc350b1469db380bf980744cf6120543d0e7bda21c4a0544cc13da027b3f56cc"
    sha256 cellar: :any, arm64_tahoe:       "5e4ad5ffce6a12a608edff0cd6498bd4aa9f8383cede313c1b052309260860fa"
    sha256 cellar: :any, arm64_sequoia:     "2ed4b8e2787074c9fe03d8ac6d12d91a9d0629bd3d04b24007724d177b0c075d"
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

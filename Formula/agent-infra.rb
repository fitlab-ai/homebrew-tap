class AgentInfra < Formula
  desc "Bootstrap tool for AI multi-tool collaboration infrastructure"
  homepage "https://github.com/fitlab-ai/agent-infra"
  url "https://registry.npmjs.org/@fitlab-ai/agent-infra/-/agent-infra-0.12.7.tgz"
  sha256 "d9e4b9e91b4276c795351beb20aabcdff8dfa2ebf38d057b329274b92338b143"
  license "MIT"
  bottle do
    root_url "https://github.com/fitlab-ai/agent-infra/releases/download/v0.12.7"
    sha256 cellar: :any, arm64_golden_gate: "3f5b726bd58473c515bd676022be075b4c34301ce8907008709fdf119f45073e"
    sha256 cellar: :any, arm64_tahoe:       "b83f6610318e010b248d610f4e76336ef968540d221f91113c1aa604d5772186"
    sha256 cellar: :any, arm64_sequoia:     "0648e5b2c6c8a44bcca2e241a430e741622f8471b708a8b9bfd67e82f090f313"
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

class Mmntum < Formula
  desc "MMNTUM operator CLI — integrations tooling and MCP server for AI agents"
  homepage "https://mmntum.ai"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.29.0/mmntum_darwin_amd64"
      sha256 "e67dd7118bd8d40f882724baf9d82b6d2cc88c5d1e132d04ac93b98618843f5b"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.29.0/mmntum_darwin_arm64"
      sha256 "28b99108eda2da89f393fab4a8da8961d30b94b6b771daff840f58994f80cbb6"
    end
  end

  on_linux do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.29.0/mmntum_linux_amd64"
      sha256 "136504bf8ff8ce6c48896598dadac23d5836025c9a2cf4e177ccdec213f7e524"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.29.0/mmntum_linux_arm64"
      sha256 "7f5622dbfed179d8cb7fd87f7c54275a2de5a6e4dd4df61e6351eeacefa3c0bd"
    end
  end

  def install
    bin.install Dir["mmntum_*"].first || Dir["dl.*"].first || Dir["*"].reject { |f| File.directory?(f) }.first => "mmntum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mmntum version")
  end
end

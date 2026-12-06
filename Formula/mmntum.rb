class Mmntum < Formula
  desc "MMNTUM operator CLI — integrations tooling and MCP server for AI agents"
  homepage "https://mmntum.ai"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.31.0/mmntum_darwin_amd64"
      sha256 "9ed35eb80e61cd8522380e279edd7b474b4f5038d93cfba2395098ccc0e8b4fb"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.31.0/mmntum_darwin_arm64"
      sha256 "cb0e5607693b7769ea2c459a9b492675c05a54e64390498d8f6c7a986f4de0e9"
    end
  end

  on_linux do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.31.0/mmntum_linux_amd64"
      sha256 "dd5efbe7bc5db510437e5f9c19d6aae09d66dbcbb106ee6b721e749513302375"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.31.0/mmntum_linux_arm64"
      sha256 "a83bf3cec32987a99c2e799fa5247e3c45eb67bf3a5f41429d606b9e9ae131a2"
    end
  end

  def install
    bin.install Dir["mmntum_*"].first || Dir["dl.*"].first || Dir["*"].reject { |f| File.directory?(f) }.first => "mmntum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mmntum version")
  end
end

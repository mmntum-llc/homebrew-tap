class Mmntum < Formula
  desc "MMNTUM operator CLI — integrations tooling and MCP server for AI agents"
  homepage "https://mmntum.ai"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.30.0/mmntum_darwin_amd64"
      sha256 "b888ed846ddf5d8e6d52485cb32a24df6672cdeb70470ec397ab42d57e23b3ea"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.30.0/mmntum_darwin_arm64"
      sha256 "2ca98c8d35f1bdf93cc6360c8f69820cd4cb6f666a10950a7cf90c127e7cbba3"
    end
  end

  on_linux do
    on_intel do
      url "https://shiftstack.ai/dl/mmntum/v0.30.0/mmntum_linux_amd64"
      sha256 "5e284bd7b7081ed96252ac37986c867b075795d978ee250e8e643b235e7bcc63"
    end
    on_arm do
      url "https://shiftstack.ai/dl/mmntum/v0.30.0/mmntum_linux_arm64"
      sha256 "703a958488b78a05ff0563609582af3777418a81fafe7a12d185bed41536cc09"
    end
  end

  def install
    bin.install Dir["mmntum_*"].first || Dir["dl.*"].first || Dir["*"].reject { |f| File.directory?(f) }.first => "mmntum"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mmntum version")
  end
end

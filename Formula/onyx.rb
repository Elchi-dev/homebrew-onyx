class Onyx < Formula
  desc "Modular reverse proxy with a live WebSocket dashboard"
  homepage "https://github.com/Elchi-dev/onyx"
  version "0.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Elchi-dev/onyx/releases/download/v0.1.2/onyx-darwin-arm64"
      sha256 "245aad0fcf028137832b5593c1b8aa1112742dabde0c63500e21494b07e8c8a6"
    else
      url "https://github.com/Elchi-dev/onyx/releases/download/v0.1.2/onyx-darwin-amd64"
      sha256 "050e291440edd0e8390da2c44d1824746ca80cddb134b738fb789311d0f592c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Elchi-dev/onyx/releases/download/v0.1.2/onyx-linux-arm64"
      sha256 "4ad0c89efb1b98f19cbed458ab54a794399057322f5eeff5a17eb40c45ecb3a6"
    else
      url "https://github.com/Elchi-dev/onyx/releases/download/v0.1.2/onyx-linux-amd64"
      sha256 "826816a8032013fde845a92a9cd111a6b79a346eadc3f2ac7938989aed75b3ce"
    end
  end

  def install
    # Determine which binary was downloaded based on OS and architecture
    binary_name = if OS.mac?
                    Hardware::CPU.arm? ? "onyx-darwin-arm64" : "onyx-darwin-amd64"
                  else
                    Hardware::CPU.arm? ? "onyx-linux-arm64" : "onyx-linux-amd64"
                  end

    # Install the platform-specific binary as 'onyx'
    bin.install binary_name => "onyx"
  end

  def caveats
    <<~EOS
      To get started with Onyx, run:
        onyx setup
      
      Then you can start the proxy and dashboard with:
        onyx start
    EOS
  end

  test do
    # Simple check to ensure the binary is executable and returns the version/help
    assert_match "Onyx", shell_output("#{bin}/onyx --help")
  end
end
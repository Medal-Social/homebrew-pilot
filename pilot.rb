class Pilot < Formula
  desc "Your AI crew, ready to fly. Medal Social's AI-powered CLI platform."
  homepage "https://github.com/Medal-Social/Pilot"
  license "Apache-2.0"
  version "0.7.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.7/pilot-darwin-arm64"
      sha256 "15c6b4dab7f2c4206d6ed7692e0e5da38cba658d659ab397197e508ba726d100" # darwin-arm64

      def install
        bin.install "pilot-darwin-arm64" => "pilot"
      end
    else
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.7/pilot-darwin-x64"
      sha256 "69f119affd864e255605f7de996b08a1d0b97cd6fd54e3a9f06cce4a13f3e929" # darwin-x64

      def install
        bin.install "pilot-darwin-x64" => "pilot"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.7/pilot-linux-arm64"
      sha256 "eea86a7525e2b1dc8fe05dacca84dbe3836e220c1b661f1ce78be91205d1fad2" # linux-arm64

      def install
        bin.install "pilot-linux-arm64" => "pilot"
      end
    else
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.7/pilot-linux-x64"
      sha256 "0d6724edfe643f355ee93db78df7477fe5d5ee05d3c3f9e9bab1f3a38ed7d42d" # linux-x64

      def install
        bin.install "pilot-linux-x64" => "pilot"
      end
    end
  end

  test do
    assert_match "pilot", shell_output("#{bin}/pilot --version")
  end
end

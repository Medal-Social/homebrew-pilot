class Pilot < Formula
  desc "Your AI crew, ready to fly. Medal Social's AI-powered CLI platform."
  homepage "https://github.com/Medal-Social/Pilot"
  license "Apache-2.0"
  version "0.7.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.6/pilot-darwin-arm64"
      sha256 "0d18c6005b13189d742373cb1fe42649fada7e7c38706e7f0fc579144e2e9ed1" # darwin-arm64

      def install
        bin.install "pilot-darwin-arm64" => "pilot"
      end
    else
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.6/pilot-darwin-x64"
      sha256 "ed2fd99db4feb27a8e3254798c0bb7a134afd60484581fe698b6e875764c3c06" # darwin-x64

      def install
        bin.install "pilot-darwin-x64" => "pilot"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.6/pilot-linux-arm64"
      sha256 "5374f0dbc7f47fa81dcc3c0d0a7efee2e1f999638d7511124b93aacde5eed410" # linux-arm64

      def install
        bin.install "pilot-linux-arm64" => "pilot"
      end
    else
      url "https://github.com/Medal-Social/Pilot/releases/download/%40medalsocial/pilot%400.7.6/pilot-linux-x64"
      sha256 "ee3a3229c7f91d131a3c51b238642f57c11d6da451e65271059f1bd294c9fde4" # linux-x64

      def install
        bin.install "pilot-linux-x64" => "pilot"
      end
    end
  end

  test do
    assert_match "pilot", shell_output("#{bin}/pilot --version")
  end
end

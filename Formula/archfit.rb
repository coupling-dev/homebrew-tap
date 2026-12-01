class Archfit < Formula
  desc "Architecture-fitness checks for AI agents and CI"
  homepage "https://github.com/coupling-dev/archfit"
  version "0.10.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-arm64"
      sha256 "465587cddbaf0b1ac16db01f7ca6ae0b3fa420d1df3e34903bf9f11212504ee5"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-amd64"
      sha256 "c748476cb8b2d9d5d3ae31082143dd55be4cfe49e6949ea849fff0e4637339d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-arm64"
      sha256 "5d2eca0ed2ca36935fbd93babd8b95e7836e94777c25bab6ee4fe5e8be972af8"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-amd64"
      sha256 "c2737bc645d4b6fab3851a5de8284f3b56361130da0ad06faacd8638d6058ed0"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "archfit-v#{version}-darwin-arm64" : "archfit-v#{version}-darwin-amd64"
    else
      Hardware::CPU.arm? ? "archfit-v#{version}-linux-arm64" : "archfit-v#{version}-linux-amd64"
    end

    bin.install binary_name => "archfit"
  end

  test do
    assert_match "archfit version", shell_output("#{bin}/archfit --version")
  end
end

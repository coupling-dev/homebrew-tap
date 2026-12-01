class Archfit < Formula
  desc "Architecture-fitness checks for AI agents and CI"
  homepage "https://github.com/coupling-dev/archfit"
  version "0.10.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-arm64"
      sha256 "e24d038f1d3d02075708ab7b17e2bc30a942c333d63e9ad9133c55f9f5aed578"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-amd64"
      sha256 "0ed5f45c8d1fb80e3621079e51143976c1ca7a2a53160978666e3518cd67e7c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-arm64"
      sha256 "febbcb21309af709ba156afef0ca1d914861e334fb6ca260fd06bf08d6045b04"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-amd64"
      sha256 "1437ac377c2165d15d0686bb9225b8e2d99a9caabf47454b3c6ebfdf442f8f51"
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

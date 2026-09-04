class Nouclip < Formula
  desc "High-performance AI video clipper & auto-shorts generator"
  homepage "https://github.com/nouverse/nouclip"
  version "0.1.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/nouverse/nouclip/releases/download/latest/nouclip-darwin-arm64"
    sha256 "c0459fac92014157c7145cc4e83eb1df1535f26804e27d6c1180c2e2a76618c5"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/nouverse/nouclip/releases/download/latest/nouclip-darwin-x64"
    sha256 "3dce5989fdaa457f726df5b6d4dbe18ada320fead1e0aa046441d44094b595e7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/nouverse/nouclip/releases/download/latest/nouclip-linux-x64"
    sha256 "03f38c6dfba00487dd5a1ba940da4b551eca3bc418b0afc5ce7723142c6d5f36"
  end

  def install
    binary_name = if OS.mac? && Hardware::CPU.arm?
      "nouclip-darwin-arm64"
    elsif OS.mac? && Hardware::CPU.intel?
      "nouclip-darwin-x64"
    else
      "nouclip-linux-x64"
    end

    bin.install binary_name => "nouclip"
  end

  test do
    system "#{bin}/nouclip", "--version"
  end
end

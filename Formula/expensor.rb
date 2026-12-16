class Expensor < Formula
  desc "Email-driven personal finance tracker"
  homepage "https://github.com/ArionMiles/expensor"
  version "0.2.9"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/ArionMiles/expensor/releases/download/v0.2.9/expensor_v0.2.9_darwin_arm64.tar.gz"
    sha256 "e97af6433886f507fd4ad3e594afc35da0a7d02cc7f36584105e6653949aef94"
  end

  on_intel do
    url "https://github.com/ArionMiles/expensor/releases/download/v0.2.9/expensor_v0.2.9_darwin_amd64.tar.gz"
    sha256 "f80fb9a21ebd0266d0f08ad1fc977501ab122e2774124c58c7c8b862cdab67ad"
  end

  def install
    bin.install "expensor"
    pkgshare.install "LICENSE", "NOTICE", "config.toml.example"
  end

  test do
    with_env(XDG_CONFIG_HOME: testpath.to_s) do
      system bin/"expensor", "init"
      assert_predicate testpath/"expensor/secret.key", :file?
    end
  end
end

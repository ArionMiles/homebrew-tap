class Expensor < Formula
  desc "Email-driven personal finance tracker"
  homepage "https://github.com/ArionMiles/expensor"
  version "0.2.8"
  license "AGPL-3.0-only"

  depends_on :macos

  on_arm do
    url "https://github.com/ArionMiles/expensor/releases/download/v0.2.8/expensor_v0.2.8_darwin_arm64.tar.gz"
    sha256 "d4ce3ef7be0de0ec52e4dc3b31c7b9b42e8ff39b20aa0cc922f7a92b6d213461"
  end

  on_intel do
    url "https://github.com/ArionMiles/expensor/releases/download/v0.2.8/expensor_v0.2.8_darwin_amd64.tar.gz"
    sha256 "5ad94b816a2f987e959560d0c791f37983f409459e696c93f20dc251aae1e678"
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

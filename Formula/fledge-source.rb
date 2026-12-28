# SPDX-License-Identifier: GPL-3.0-only
class FledgeSource < Formula
  desc "Fledge macOS productivity utility, compiled locally from source"
  homepage "https://github.com/ray-math/fledge"
  url "https://github.com/ray-math/fledge/releases/download/v0.0.1/Fledge-0.0.1-matching-source.tar.gz"
  version "0.0.1"
  sha256 "487d35ed269930ff1ec2c3e41d55bf044938371acccad0c17664ae438a5e2e89"
  license "GPL-3.0-only"

  depends_on macos: :ventura

  def install
    ENV["FLEDGE_PUBLIC_BETA"] = "1"
    ENV["BARO_TEST_ONLY"] = "0"
    ENV["BARO_NATIVE_ONLY"] = "0"
    ENV["BARO_MIGRATE_ADHOC"] = "0"
    ENV.delete("SIGN_IDENTITY")
    ENV.delete("BARO_PREVIOUS_APP")
    system "./build.sh", buildpath/"build-brew-beta"
    prefix.install "build-brew-beta/Fledge.app"
    prefix.install "LICENSE"
  end

  def caveats
    <<~EOS
      Fledge is a locally built, ad hoc-signed beta, not notarized by Apple.
      macOS may refuse to open it. Keep macOS security protections enabled.
      It is separate from the legacy Baro formula; do not replace an existing Fledge installation.
      If you are testing on a clean profile, open the app from #{opt_prefix}/Fledge.app.
      Enable Accessibility and, if requested, Input Monitoring only if you trust the reviewed source.
    EOS
  end

  test do
    assert_predicate prefix/"Fledge.app", :directory?
    system "/usr/bin/codesign", "--verify", "--strict", "--all-architectures", prefix/"Fledge.app"
    assert_match "arm64", shell_output("/usr/bin/lipo -archs #{prefix}/Fledge.app/Contents/MacOS/Fledge")
    assert_match "x86_64", shell_output("/usr/bin/lipo -archs #{prefix}/Fledge.app/Contents/MacOS/Fledge")
  end
end

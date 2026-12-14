class Boogie < Formula
  desc "Command-line viewer for ARINC 424 and DAFIF navigation data"
  homepage "https://github.com/mitre-public/boogie-cli"
  url "https://github.com/mitre-public/boogie-cli/releases/download/8.1.1-2/boogie-8.1.1-2.tar.gz"
  sha256 "a28a9c830c18fc687a6ddf724ae150573726e849dfa4024d42fbb12d0cbf1b2a"
  license "Apache-2.0"

  # Releases are tagged with the Boogie version and a release number, e.g. 8.1.1-1.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+-\d+)$/i)
    strategy :github_latest
  end

  depends_on "openjdk"

  def install
    rm "bin/boogie.bat"
    libexec.install Dir["*"]
    (bin/"boogie").write_env_script libexec/"bin/boogie", Language::Java.overridable_java_home_env
  end

  test do
    assert_match "boogie #{version} ", shell_output("#{bin}/boogie --version")

    # The KBOS airport record from the FAA CIFP, ARINC 424-19.
    airport = "SUSAP KBOSK6ABOS     0     100YHN42214660W071002300W015000019         " \
              "1800018000C    MNAR    GENERAL EDWARD LAWRENCE LOGAN 322191711"
    output = pipe_output("#{bin}/boogie -f - -s 19 -c Airport -i KBOS", "#{airport}\n")
    # Output is UTF-8 even without a UTF-8 locale, as in `brew test`.
    assert_match "KBOS — GENERAL EDWARD LAWRENCE LOGAN", output
    assert_match "Coordinates: 42.362944, -71.006389", output
  end
end

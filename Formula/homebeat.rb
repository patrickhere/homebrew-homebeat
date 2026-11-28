class Homebeat < Formula
  desc "Self-hosted agent that looks after a family's computers"
  homepage "https://homebeat.dev"
  # the installer only: it downloads the newest signed agent, enrolls the
  # mac and starts the service, which then updates itself. brew keeps no
  # second copy of the agent
  url "https://github.com/patrickhere/homebeat/archive/4129b0948df052a1f759ae6603f22e3a27f057e8.tar.gz"
  version "0.2.3"
  sha256 "ca199888270b5c4ca7b216e2ef7aba795d612c683573cf77c07af31702fe4e86"
  license "MIT"

  def install
    bin.install "install.sh" => "homebeat-setup"
  end

  def caveats
    <<~EOS
      mint an enroll token on your homebeat server, then:
        sudo HOMEBEAT_SERVER=https://your-server HOMEBEAT_TOKEN=<token> #{opt_bin}/homebeat-setup

      the agent lives in /usr/local/bin/homebeat and updates itself, so
      brew upgrade only changes this installer. run homebeat-setup again to
      upgrade the agent in place, and sudo homebeat uninstall to remove it.
    EOS
  end

  test do
    assert_match "install needs root", shell_output("#{bin}/homebeat-setup 2>&1", 1)
  end
end

class Homebeat < Formula
  desc "Self-hosted agent that looks after a family's computers"
  homepage "https://homebeat.dev"
  # the installer only: it downloads the newest signed agent, enrolls the
  # mac and starts the service, which then updates itself. brew keeps no
  # second copy of the agent
  url "https://github.com/patrickhere/homebeat/archive/b8bf7eb2b5eaf79fec58627ae1cfe5dff59581ec.tar.gz"
  version "0.2.5"
  sha256 "e51d6b0b0eac2004ba18539d529a08656bbb4b4abdf4f39023ab18f49362d97f"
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

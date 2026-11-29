class Homebeat < Formula
  desc "Self-hosted agent that looks after a family's computers"
  homepage "https://homebeat.dev"
  # the installer only: it downloads the newest signed agent, enrolls the
  # mac and starts the service, which then updates itself. brew keeps no
  # second copy of the agent
  url "https://github.com/patrickhere/homebeat/archive/07eb50e7d5f98d1d938e940bad3eef5fe765a324.tar.gz"
  version "0.2.4"
  sha256 "a6d85cee4229982d236d1fae95046520f2a1cd539ad5297962a62793f95b5999"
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

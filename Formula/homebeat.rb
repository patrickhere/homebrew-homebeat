class Homebeat < Formula
  desc "Self-hosted agent that looks after a family's computers"
  homepage "https://homebeat.dev"
  # the installer only: it downloads the newest signed agent, enrolls the
  # mac and starts the service, which then updates itself. brew keeps no
  # second copy of the agent
  url "https://github.com/patrickhere/homebeat/archive/0ceb3c4e217e852d903d18e114543ebfafbb26e4.tar.gz"
  version "0.2.6"
  sha256 "edfdd1138bcf6925a691b1fba4384d10a37dc4206ecfe42cb224de8db6e9147f"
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

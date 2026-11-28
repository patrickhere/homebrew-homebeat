# homebrew-homebeat

the brew tap for [homebeat](https://github.com/patrickhere/homebeat). the
formula installs `homebeat-setup`, the same installer as the one-liner on
[homebeat.dev](https://homebeat.dev):

```sh
brew install patrickhere/homebeat/homebeat
sudo HOMEBEAT_SERVER=https://your-server HOMEBEAT_TOKEN=<token> $(brew --prefix)/bin/homebeat-setup
```

the agent itself lives in `/usr/local/bin/homebeat` and updates itself from
your server, so brew only ever holds the installer.

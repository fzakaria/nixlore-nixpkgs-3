From: "pharpend" <pharpend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3status needs a default configuration file
Date: Sun, 23 Nov 2014 16:13:13 +0000
Message-ID: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093
X-GitHub-Login: pharpend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:
1.  Install `i3status` by adding it to `environment.SystemPackages`.
2.  Run the command `i3status`.
3.  Observe this error:
   
   ```
   Unable to find the configuration file (looked at ~/.i3status.conf, $XDG_CONFIG_HOME/i3status/config, /etc/i3status.conf and $XDG_CONFIG_DIRS/i3status/config)
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5093

From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnunet: add GNS nsswitch configuration option
Date: Sun, 26 Jan 2020 13:19:41 +0000
Message-ID: <78542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78542
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gnunet.org/handbook/gnunet.html#Configuring-the-GNS-nsswitch-plugin
There should be an option in configuration.nix to add the necessary entries to `/etc/nsswitch.conf`.
Right now this can probably be achieved with `system.nssHosts`.
This might require building with `--with-sudo=yes`.

Related: #63971

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78542

From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aria2 module not working
Date: Wed, 17 Jan 2018 23:06:27 +0000
Message-ID: <33991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33991
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that somebody forgot to put the aria2.nix line into nixos/modules/module-list.nix

I can't use:
`services.aria2.enable = true;`

and I don't see aria2 entry in module-list-nix

when I try to rebuild I get:
`error: The option services.aria2' defined in /etc/nixos/configuration.nix' does not exist.`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33991

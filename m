From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: define defaut state dir (/var...) prefix
Date: Tue, 18 Feb 2014 09:16:11 +0000
Message-ID: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need an option to define a default state dir prefix, something like `system.defaultStateDir = "/var";`. other nixos modules can then use it like `dataDir = ${config.system.defaultStateDir}/db/postgresql;`.

I want to know:
- Where should i put this option(in which nixos file, under which namespace)?
- Do you see any problems with this behaviour?

This is also related to https://github.com/NixOS/nixpkgs/issues/1689

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1773

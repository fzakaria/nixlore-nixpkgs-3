From: "pakanek" <pakanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tools need by k3b are not installed
Date: Tue, 22 Jul 2014 23:25:28 +0000
Message-ID: <3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3348
X-GitHub-Login: pakanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I install k3b using `nix-env -i k3b` and run k3b it will complain about missing tools. In addition you need to run `nix-env -i dvd+rw-tools cdrdao cdrtools cdrkit`. Is it possible to install those tools with k3b as dependencies?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3348

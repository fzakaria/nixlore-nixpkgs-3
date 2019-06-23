From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix package search shows wrong nix expression for Wego
Date: Sun, 23 Jun 2019 00:59:08 +0000
Message-ID: <63679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63679
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Nix package search](https://nixos.org/nixos/packages.html#wego) shows the wrong location in "nix expressions" for the package [Wego](https://github.com/NixOS/nixpkgs/blob/982b5ee26f079656875e299b772147217fcc09a2/pkgs/applications/misc/wego/default.nix). 

The location shown on nixos.org is `lib/attrsets.nix` when the true nix expression is `pkgs/applications/misc/wego`. This should probably be replaced.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63679

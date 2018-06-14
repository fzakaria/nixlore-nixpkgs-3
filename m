From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to pass cabal2nix arguments to callCabal2nix
Date: Thu, 14 Jun 2018 21:40:04 +0000
Message-ID: <42051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42051
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callCabal2nix` is essentially a funnier version of `haskelSrc2nix`, but the latter has a very useful (for me) `extraCabal2nixOptions` argument. There seems to be no way to pass it to `callCabal2nix`.

Any ideas what would be the best way of changing this?

@peti @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42051

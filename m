From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "This version of Nixpkgs requires Nix >= 1.10" messages points to outdated wiki page
Date: Mon, 20 Feb 2017 05:52:54 +0000
Message-ID: <23013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23013
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When someone tries to run nixos-rebuild with a too-old version of nix, they'll see this error message:
```This version of Nixpkgs requires Nix >= 1.10, please upgrade! See https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs```

However, the [instructions at that wiki page](https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs) are out of date (e.g. the URL in the example ```curl``` command gives a 404), and the wiki's being shut down in any case.

See for example [this nix-dev thread](http://lists.science.uu.nl/pipermail/nix-dev/2017-February/022848.html).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23013

From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skype: Use a larger icon for the .desktop file
Date: Mon, 11 Apr 2016 12:17:19 +0000
Message-ID: <14591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14591
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The current skype icon used in the .desktop file looks blurry, as it quite small (48x48px). Using a larger one (128x128) looks much better (see attached screenshot).

![screenshot from 2016-04-11 14-10-29](https://cloud.githubusercontent.com/assets/123539/14426549/0663f834-fff0-11e5-9762-f41e74179d82.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14591
base-commit: 48972763c86066ce2f62e65326b2329d493caf92

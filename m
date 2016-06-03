From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terraria-server: 1.3.0.8 -> 1.3.1.1
Date: Fri, 03 Jun 2016 20:44:58 +0000
Message-ID: <15966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15966
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest version
###### Things done

Did a nix-build of the package and tested the resulting binary; was able to create a new world and connect to it via my client running 1.3.1.1 via Steam.
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note that they changed their releases to package Mac+Windows+Linux in a single binary now for some reason, which is why I had to change as much as I did.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15966
base-commit: 4f95f128922828219ff7a073b5a24d6815cc5297

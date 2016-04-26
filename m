From: "kcomplexes" <kcomplexes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add new displaymanager: wtftw
Date: Tue, 26 Apr 2016 11:39:09 +0000
Message-ID: <15000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15000
X-GitHub-Login: kcomplexes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Built from latest commit: b84fdc0  ( https://github.com/Kintaro/wtftw)
While it buils without error, using --check results in the following error 

> error: derivation ‘/nix/store/pkn17n2n3bn8wxqik46h3kz5akk24rdw-wtftw.drv’ may not be deterministic: output ‘/nix/store/x8qscv3snig2c5ma5zf26g4s0mminmv1-wtftw’ differs

I am not sure how to go about fixing this issue

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15000
base-commit: ae8a3a14f03cda32340dd55905b4d8c1b18b0446

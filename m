From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iwd: 2017-12-14 -> 0.1
Date: Wed, 07 Mar 2018 18:34:03 +0000
Message-ID: <36440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36440
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[wireless/iwd.git — build: Don't provide iwd/main.conf during make install](https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=0cf589e13d10ef5a6b893b4e4a6f48e7dd169777)
[wireless/iwd.git — build: Add support for installing systemd service unit](https://git.kernel.org/pub/scm/network/wireless/iwd.git/commit/?id=c31244ddecb91144276dafb366d9dca350f97eba)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36440
base-commit: cbed7cdaf0d922ed0ef0a0881ee7caac29698e83

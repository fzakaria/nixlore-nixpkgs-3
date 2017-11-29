From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx-skk: init at 0.1.4
Date: Wed, 29 Nov 2017 03:49:29 +0000
Message-ID: <32153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32153
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

(This is a sequel to the pull requests `skktools`: init at 1.3.3 #30778, `skk-dicts`: init at 2017-10-26 #30960 and `libskk`: init at 1.0.2 #32108.)

`fcitx-skk` is a `fcitx` engine that implements the kana-to-kanji conversion logic for the SKK Japanese input method.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32153
base-commit: b8ddde411c99ce50d737c8402e6c53ae0532c81c

From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libskk: init at 1.0.2
Date: Mon, 27 Nov 2017 13:51:14 +0000
Message-ID: <32108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32108
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

(This is a sequel to the pull requests `skktools: init at 1.3.3 #30778` and `skk-dicts: init at 2017-10-26 #30960`.)

`libskk` is a library that implements the kana-to-kanji conversion logic for the SKK Japanese input method.

The motivation for having `libskk` in nixpkgs comes from the desire to have
`fcitx-skk` in `fcitx-engines`, which depends on `libskk`. Further pull requests are planned for fcitx-skk (a fcitx engine).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32108
base-commit: ba3a792435ee13269d1da5997581454145e2d626

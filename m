From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add Source Han Serif font
Date: Tue, 04 Apr 2017 14:46:36 +0000
Message-ID: <24624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24624
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Source Han Serif font is an OpenType pan-CJK serif font family by Adobe. 
It contains Japanese, Korean, Traditional Chinese, and Simplified Chinese glyphs. 
The font is licensed under SIL Open Font License.

https://github.com/adobe-fonts/source-han-serif
https://source.typekit.com/source-han-serif

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested with Inkscape.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24624
base-commit: 5861ba39a3fc54605cb65006b725d9b45f8832b0

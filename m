From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotty: 0.6.0-RC1 -> 0.8.0-RC1
Date: Thu, 07 Jun 2018 11:17:46 +0000
Message-ID: <41626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41626
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/lampepfl/dotty/releases

New features :
- [0.7.0](https://github.com/lampepfl/dotty/releases/tag/0.7.0)
  -  Enum Simplification lampepfl/dotty/pull/3872
  -  Erased terms lampepfl/dotty/pull/3342
  -  Improved IDE support lampepfl/dotty/pull/3960
  -  Improved GADT support lampepfl/dotty/pull/3918, lampepfl/dotty/pull/3990, lampepfl/dotty/pull/4034
- [0.8.0](https://github.com/lampepfl/dotty/releases/tag/0.8.0-RC1)
  - sbt 1 support lampepfl/dotty/pull/3872
  -  Unchecked warnings lampepfl/dotty/pull/4045
  -  Kind Polymorphism lampepfl/dotty/pull/4108
  -  Improved support for SAM type lampepfl/dotty/pull/4152

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41626
base-commit: 01040d9c27cce96a095dffe8225e220fb8e8dbcc

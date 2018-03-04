From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scantailor-advanced: init at 1.0.12
Date: Sun, 04 Mar 2018 11:59:11 +0000
Message-ID: <36288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36288
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The [original project](https://github.com/scantailor/scantailor) has seen its last commit in 2016. This [fork](https://github.com/4lex4/scantailor-advanced) of Scan Tailor combines the efforts of two other forks (Scan Tailor Featured and Scan Tailor Enhanced), is actively developed and well received judging by this [thread](https://forum.diybookscanner.org/viewtopic.php?f=21&t=3455) on the DIY Book Scanner forum.

Additionally Scan Tailor Advanced supports Qt5 unlike Scan Tailor.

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
cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36288
base-commit: d070199a24fcb962e898763b512a5f5b0833aca4

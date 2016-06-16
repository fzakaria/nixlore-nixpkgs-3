From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shfmt: 2016-06-15 -> 2016-06-16
Date: Thu, 16 Jun 2016 13:57:34 +0000
Message-ID: <16272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16272
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to a version that fixes an annoying bug
###### Things done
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

Among other improvements the author fixed mvdan/sh#13

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16272
base-commit: c05271adf960f1067dba6f24738adaf2074885fa

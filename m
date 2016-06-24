From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Matplotlib tkagg
Date: Fri, 24 Jun 2016 15:00:29 +0000
Message-ID: <16476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16476
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Fix #15993 (Add TkAgg backend to matplotlib)
- Be able to build matplotlib on non-NixOS without interference from libraries installed in `/usr`, and `/usr/local`.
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
- [x] Tested execution of all binary files (usually in `./result/bin/`) (there are none)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16476
base-commit: c88b4060e066aee05a03413a4e9ec2702ebad00d

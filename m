From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Rust updates
Date: Wed, 16 Nov 2016 11:31:26 +0000
Message-ID: <20460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20460
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updated rust, cargo and rustfmt to their latest versions. Marked exa and tokei as broken as updating isn't enough for them to compile. Pinging maintainers: @ehegnes for exa and @gebner for tokei.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20460
base-commit: fcb6a18f374387498e7f892ade444527ae93e5ec

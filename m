From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] googleearth: 7.1.4.1529 -> 7.1.8.3036-r0
Date: Thu, 22 Mar 2018 20:47:14 +0000
Message-ID: <37655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37655
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes broken URL and broken start script (sha256 of the debs remains the same)
Tested on NixOS 17.09, it builds, but the program hangs at the splash screen.
Not sure if it's just my system or happens to others as well, testing/feedback welcome.

See also #30491
cc @viric  @peterhoeg @chris-martin

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/37655
base-commit: e718df678de341a37ef503ae10fb34c62bedfe0a

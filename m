From: "TravisWhitehead" <TravisWhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: 0.0.4 -> 0.0.5
Date: Mon, 14 May 2018 19:14:55 +0000
Message-ID: <40517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40517
X-GitHub-Login: TravisWhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Discord breaks on every version change. This has been fixed in `master`, but not yet in `release-18.03`.  (I'm not sure if this is the correct way to backport, please correct me if not.)

cc @MP2E

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40517
base-commit: ef779f836b22f873d9bc625578a10fb536aba4aa

From: "RubenAstudillo" <RubenAstudillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stepmania: 5.0.12 -> 5.1.0-b2
Date: Sun, 03 Mar 2019 05:18:07 +0000
Message-ID: <56765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56765
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The build on 5.0.12 fails to start with message "Fatal: crash from within the crash signal handler". This was solved on the 5.1 branch as said on stepmania's github, so we update.

###### Things done

Update the version field, hash and output directory to 5.1.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56765
base-commit: abe6ff7e8a21611c669dfe3bd114637ab27ac7da

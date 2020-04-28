From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 07:38:18 +0000
Message-ID: <86174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Make kvmtool available.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This project doesn't really do releases or version numbers.  This is the latest git commit, with the git committer date as version number, adopting the same convention that other package repositories are using: https://repology.org/project/kvmtool/versions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86174
base-commit: 92212a59df51900437beba6d98dc3da9a84ccdb2

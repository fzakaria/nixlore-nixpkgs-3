From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lorri: unstable-2020-01-09 -> 1.0 (backport to release-19.09)
Date: Wed, 05 Feb 2020 12:05:42 +0000
Message-ID: <79261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79261
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from commit 42a2668eb07b169264bca841a1ae31a11452b178.

###### Motivation for this change

Backport of https://github.com/NixOS/nixpkgs/pull/79230. We want lorri 1.0, the first stable version, in NixOS 19.09.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79261
base-commit: 4e3aa3de412249ac422272d7ee9193934e6a958f

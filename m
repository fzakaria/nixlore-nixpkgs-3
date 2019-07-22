From: "max-wittig" <max-wittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-runner: 12.0.2 -> 12.1.0
Date: Mon, 22 Jul 2019 06:31:04 +0000
Message-ID: <65249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65249
X-GitHub-Login: max-wittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Corresponding runner for GitLab version 12.1.0
* Update to latest version: https://gitlab.com/gitlab-org/gitlab-runner/blob/v12.1.0/CHANGELOG.md

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @bachp
/cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65249
base-commit: 2000a9ebcbf60572642cfae5a9196444fe35aa82

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [19.09] gitlab backports
Date: Thu, 31 Oct 2019 23:31:11 +0000
Message-ID: <72395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72395
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports recent gitlab updates to 19.09:

* ac86816312e - gitlab: 12.4.0 -> 12.4.1 <talyz>
* 5f49f971b19 - gitlab-runner: 12.4.0 -> 12.4 <Max Wittig>
* bac832e4ca3 - nixos/gitlab: Remove the old lib symlink in the state directory <talyz>
* d0d6d8f0329 - nixos/gitlab: Abort on error and use of unset variables <talyz>
* 95d999b3be8 - gitlab: 12.3.5 -> 12.4.0 <talyz>

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @max-wittig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72395
base-commit: c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31

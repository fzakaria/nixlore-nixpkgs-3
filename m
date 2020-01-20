From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ingen: unstable-2017-07-22 unstable-2019-12-09
Date: Mon, 20 Jan 2020 12:30:41 +0000
Message-ID: <78102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78102
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Probably needs most of:
https://github.com/NixOS/nixpkgs/pull/78101
https://github.com/NixOS/nixpkgs/pull/78100
https://github.com/NixOS/nixpkgs/pull/78095
https://github.com/NixOS/nixpkgs/pull/78094
https://github.com/NixOS/nixpkgs/pull/78093
https://github.com/NixOS/nixpkgs/pull/65152
https://github.com/NixOS/nixpkgs/pull/65153

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78102
base-commit: 5f3a55cef7aed9946ad3798cab242a554b9fcb49

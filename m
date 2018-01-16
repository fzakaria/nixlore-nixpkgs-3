From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linode-api: 4.1.2b0 -> 4.1.6b0
Date: Tue, 16 Jan 2018 10:49:32 +0000
Message-ID: <33928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33928
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Needed because the underlying HTTP endpoint has also changed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [N/A] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

I've run `nix-shell -I "nixpkgs=." -p nox --run "nox-review wip"` .

It makes result and result-2 folders for python3.6-linode-api and python2.7-linode-api. I haven't managed to import them into Python though. Presumably I need to do something with the PYTHONPATH environment variable?

- [N/A] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33928
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

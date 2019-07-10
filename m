From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] node-packages-v10: add sass cli program
Date: Wed, 10 Jul 2019 11:36:34 +0000
Message-ID: <64566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64566
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `nodePackages.sass` which is a popular css preprocessor CLI according to [node section of nixpkgs manual](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md). Includes a regen commit.

Checklist (i consider unchecked as inapplicable):

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64566
base-commit: 11b8159328358cc90165017a0cc9de3fc18c99d0

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hugo: 0.55.4 -> 0.57.2
Date: Sun, 25 Aug 2019 20:24:28 +0000
Message-ID: <67462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67462
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump.
* Release notes: [0.55.5](https://gohugo.io/news/0.55.5-relnotes/), [0.55.6](https://gohugo.io/news/0.55.6-relnotes/), [0.56](https://gohugo.io/news/0.56.0-relnotes/), [0.56.1](https://gohugo.io/news/0.56.1-relnotes/), [0.56.2](https://gohugo.io/news/0.56.2-relnotes/), [0.56.3](https://gohugo.io/news/0.56.3-relnotes/), [0.57](https://gohugo.io/news/0.57.0-relnotes/), [0.57.1](https://gohugo.io/news/0.57.1-relnotes/), [0.57.2](https://gohugo.io/news/0.57.2-relnotes/)
* Commit diff: https://github.com/gohugoio/hugo/compare/v0.55.4...v0.57.2

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67462
base-commit: fa5a231313bb870eea2878ce5035b26ea52d734c

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-release: 0.6.2 -> 0.7.2
Date: Tue, 18 Jun 2019 17:20:46 +0000
Message-ID: <63459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update repology entry

I was able to test the x64-linux binary, but not the others. Trusting the maintainer to have released valid binaries.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
$ nix path-info -Sh /nix/store/xndx4xnvzlxywvdsx3xjwac3vpcqqxq2-github-release-0.6.2
/nix/store/xndx4xnvzlxywvdsx3xjwac3vpcqqxq2-github-release-0.6.2           7.3M

$ nix path-info -Sh ./result
/nix/store/sh3pzyy2mksrg85g6vijjnl9pxd8i2p8-github-release-0.7.2           7.4M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63459
base-commit: dfa2fb9624fb2b529c1e55a9668733a4b95ff70f

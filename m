From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Tue, 04 Jun 2019 22:21:52 +0000
Message-ID: <62708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was missing Beyond Compare merge/diff application in the repo.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Notes
This is initial commit. App works on my NixOS machine with xmonad. I have not tested it with other windows managers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62708
base-commit: b4ae37b39a62460a993596e821ae9ce1a9a229c3

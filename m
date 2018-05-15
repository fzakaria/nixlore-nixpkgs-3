From: "euantorano" <euantorano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 16:14:57 +0000
Message-ID: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556
X-GitHub-Login: euantorano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the version of Nim to the current release, 0.18.0.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I haven't had time to test this at all as I'm new to Nix, but this is a releatively minor change that should hopefully just work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40556
base-commit: f19845c763b9d35bc42080f1b4aba78bded6f4f8

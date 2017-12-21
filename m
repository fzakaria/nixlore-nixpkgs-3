From: "samvher" <samvher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] idris-modules: clarify usage of with-packages
Date: Thu, 21 Dec 2017 08:05:47 +0000
Message-ID: <32925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32925
X-GitHub-Login: samvher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It took me a really long time (almost a day) to figure out how to use this, being unfamiliar with the way idris uses packages and with limited experience with nix expressions. The usage turned out to be rather simple but it would help if it's spelled out more. Also, if I actually include prelude and base in the desired libraries I get an error so I think that remark can be removed.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32925
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

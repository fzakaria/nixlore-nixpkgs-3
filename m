From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] FireHOL: init at 3.1.4
Date: Fri, 08 Sep 2017 16:04:30 +0000
Message-ID: <29124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29124
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This commit adds the [FireHOL-software](https://firehol.org/) (v3.1.4) and it's dependency [iprange](https://github.com/firehol/iprange) (v1.0.3). The FireHOL-package also contains FireQOS, which is a human-friendly `tc`-wrapper. A NixOS-module to interact with FireQOS was also provided.

Edit: I just realized that I added my files after the `17.03`-tag and there are a lot of commits..
Edit 2: Please have a look at #29125 and ignore this mess.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29124
base-commit: 653cad7a3ced572d92f611e14b180eb54e0124bf

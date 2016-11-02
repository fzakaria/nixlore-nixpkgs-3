From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8812au: compiles on linux 4.8
Date: Wed, 02 Nov 2016 06:29:27 +0000
Message-ID: <20073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20073
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

rtl8812au couldn't be built for linux kernel 4.8

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested on unstable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20073
base-commit: 4008300243c3b8e3a24202feb0057b70f1139ac6

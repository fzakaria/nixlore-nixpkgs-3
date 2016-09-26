From: "justinweiss" <justinweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: enable the darwin platform
Date: Mon, 26 Sep 2016 23:11:48 +0000
Message-ID: <18990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18990
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Syncthing has been working just fine for me on Mac OS X for a few months now (except for the Go issues a few weeks ago). I didn't see any reason not to enable builds under darwin.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18990
base-commit: 0b3af01036e0dc319a1cb4690ced353f76adf3dc

From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino: 1.0.6 -> 1.6.6
Date: Mon, 09 May 2016 02:06:29 +0000
Message-ID: <15310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15310
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)

I couldn't find this option. Has it been renamed?
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)

Tested compiling and uploading programs to Arduinos.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15310
base-commit: 135fe56183a2c125a777ce59aa5e78f51f3dfec2

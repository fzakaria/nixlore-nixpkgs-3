From: "yawnt" <yawnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jdk: keep source files for IDE support
Date: Mon, 02 May 2016 08:19:02 +0000
Message-ID: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155
X-GitHub-Login: yawnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

some IDEs need access to src.zip in order to provide better autocompletion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15155
base-commit: cf224573d6c10d8b0dd854c06ee34e3f494898af

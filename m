From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zgrviewer: pass arguments and use full java path
Date: Tue, 18 Oct 2016 02:49:14 +0000
Message-ID: <19637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19637
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I don't have java in my user environment and want to use zgrviewer, and to be able to pass files on the command line.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

So the user doesn't need java in their environment and can pass
filenames on the command line.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19637
base-commit: a6e4e8f600e67af8dc7c03c14058d1c0a02ddc1a

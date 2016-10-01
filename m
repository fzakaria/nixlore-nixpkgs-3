From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 04:10:59 +0000
Message-ID: <19117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed that library in order to build another custom package. Might be useful for others.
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) AFAIK.

---

There is place for amelioration: static and dynamic builds and corresponding pkg-config file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19117
base-commit: 63393b2d4e4fcbf9939d194353a618d6ba5cd2e5

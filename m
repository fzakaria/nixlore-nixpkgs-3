From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellcheck: renamed without camelCase
Date: Sat, 08 Oct 2016 09:13:08 +0000
Message-ID: <19356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19356
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I started to package this program because i coulnd find it,
I expected the package to have a non camelCase name.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I started to package this program because i coulnd find it,
I expected the package to have a non camelCase name.

In the Contributors Guide 10.2 states the name shouldnt be in uppercase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19356
base-commit: b59b89d9e38805250dedbd0da8589f6835ecb728

From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newer version of Notepadqq (1.2.0 vs 0.53.0 packaged) is out
Date: Mon, 23 Oct 2017 12:03:25 +0000
Message-ID: <30719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30719
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Notepadqq 1.2.0 is out, I have tried to bump the version in the [default.nix file for Notepadqq](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/notepadqq/default.nix), along with the git revision hash, of course, so that I could start a pull request, but the build failed (i.e. running `nix-build --keep-failed --expr 'with import <nixpkgs> {}; callPackage ./default.nix {}'` from within the notepadqq subdirectory of this repo) with the error:
```bash
error: anonymous function at /data/GitHub/others/nixpkgs/pkgs/applications/editors/notepadqq/default.nix:1:1 called without required argument ‘qtbase’, at /nix/store/vnx9c3pa5wr98szgmh9bq844n35h5px7-nixpkgs-18.03pre118082.00e56fbbee/nixpkgs/lib/customisation.nix:74:12
```
Thanks for your time

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30719

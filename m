From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtorrent-rasterbar is broken
Date: Wed, 27 Jun 2018 07:47:15 +0000
Message-ID: <42640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42640
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
commit https://github.com/NixOS/nixpkgs/commit/587b1b77f23e39d10c70c8309291e18ed97d0a36 updated default boot to 1.67, but libtorrent 1.1.7 [cannot be built against boost 1.67](https://github.com/arvidn/libtorrent/issues/2927).


### Steps to reproduce

Try to build libtorrent.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes` 
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gsqxmqmpbq40d62z0fnbyih00lgzx0ac-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42640

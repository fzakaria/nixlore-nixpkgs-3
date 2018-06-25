From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 18:41:02 +0000
Message-ID: <42351.c400053826@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400053826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42351&attempt_id=a3a2f8df-9aec-48d4-8a40-1dabdc016670)

Attempted: qt511.qtbase

Partial log (click to expand)
```
shrinking /nix/store/4lb9ngfsmyn63khqi15nqlnprz6aiqn7-gdk-pixbuf-2.36.12-installedTests/libexec/installed-tests/gdk-pixbuf/cve-2015-4491
shrinking /nix/store/4lb9ngfsmyn63khqi15nqlnprz6aiqn7-gdk-pixbuf-2.36.12-installedTests/libexec/installed-tests/gdk-pixbuf/animation
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lb9ngfsmyn63khqi15nqlnprz6aiqn7-gdk-pixbuf-2.36.12-installedTests/libexec
patching script interpreter paths in /nix/store/4lb9ngfsmyn63khqi15nqlnprz6aiqn7-gdk-pixbuf-2.36.12-installedTests
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/4lb9ngfsmyn63khqi15nqlnprz6aiqn7-gdk-pixbuf-2.36.12-installedTests...
cannot build derivation '/nix/store/r2qfgqqmq4jjf44n6i8m8fcd34rpzbq5-gtk+3-3.22.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w40hr6l9lwbdwf3ay2rshz4nkmc34nks-qtbase-5.11.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/w40hr6l9lwbdwf3ay2rshz4nkmc34nks-qtbase-5.11.1.drv' failed
```

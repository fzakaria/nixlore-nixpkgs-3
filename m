From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: embed path to xrandr
Date: Thu, 22 Feb 2018 07:43:59 +0000
Message-ID: <35314.c367593803@nixpkgs.nixlore.dev>
In-Reply-To: <35314@nixpkgs.nixlore.dev>
References: <35314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35314#issuecomment-367593803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35314&attempt_id=10c12192-268e-4432-aadc-8b07ff7c2f6e)

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4/lib  /nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4/bin
patching script interpreter paths in /nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4
/nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4...
/nix/store/8xkyd70rdbrsxv96cwr64jzpr85ssqhh-autorandr-1.4
```

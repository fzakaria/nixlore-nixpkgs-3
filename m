From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.2 -> 2.0.3
Date: Thu, 15 Mar 2018 08:11:05 +0000
Message-ID: <37078.c373294186@nixpkgs.nixlore.dev>
In-Reply-To: <37078@nixpkgs.nixlore.dev>
References: <37078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37078#issuecomment-373294186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37078&attempt_id=a50e9ddd-3b50-4ac2-9755-056792aef5a9)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.3'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3
shrinking /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3/lib/pgroonga.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3/lib  /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3/bin
patching script interpreter paths in /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3
checking for references to /build in /nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3...
/nix/store/p6wr7x4mag38r2g5i3yhcr39m7vydvcv-pgroonga-2.0.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zeitgeist:_1.0_=E2=86=92_1.0.1?=
Date: Sun, 25 Feb 2018 18:28:40 +0000
Message-ID: <35562.c368332152@nixpkgs.nixlore.dev>
In-Reply-To: <35562@nixpkgs.nixlore.dev>
References: <35562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35562#issuecomment-368332152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35562&attempt_id=da9ced4b-8719-4509-862f-9abce0261813)

Partial log (click to expand)
```
shrinking /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/bin/zeitgeist-daemon
shrinking /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/lib/libzeitgeist-2.0.so.0.0.0
gzipping man pages under /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/lib  /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/bin 
patching script interpreter paths in /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1
checking for references to /tmp/nix-build-zeitgeist-1.0.1.drv-0 in /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
Moving /nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/lib/python2.7 to /nix/store/yw68mj2l4hy1na0sda5y9n9v6r7pdmc1-zeitgeist-1.0.1-py/lib/python2.7
rmdir: failed to remove '/nix/store/l7rvi48k0xzwdisw3s2530nq79gxlc3w-zeitgeist-1.0.1/lib': Directory not empty
```

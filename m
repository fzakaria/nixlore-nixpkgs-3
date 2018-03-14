From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qca-qt5 build on darwin
Date: Wed, 14 Mar 2018 18:28:18 +0000
Message-ID: <36930.c373127865@nixpkgs.nixlore.dev>
In-Reply-To: <36930@nixpkgs.nixlore.dev>
References: <36930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36930#issuecomment-373127865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36930&attempt_id=7dd2a4fd-7d4e-41ce-8904-ec73fdac80ce)

Attempted: qca-qt5

Partial log (click to expand)
```
shrinking /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-gnupg.so
shrinking /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-softstore.so
shrinking /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/lib/libqca-qt5.so.2.1.3
gzipping man pages under /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/lib  /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3/bin 
patching script interpreter paths in /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3
checking for references to /tmp/nix-build-qca-qt5-2.1.3.drv-0 in /nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3...
postPatchMkspecs
/nix/store/qrgv3dj04jvprkr4vbhvw90ap2fpagll-qca-qt5-2.1.3
```

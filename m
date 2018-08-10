From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: Add darwin support
Date: Fri, 10 Aug 2018 07:01:06 +0000
Message-ID: <44850.c411994292@nixpkgs.nixlore.dev>
In-Reply-To: <44850@nixpkgs.nixlore.dev>
References: <44850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44850#issuecomment-411994292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44850&attempt_id=01757761-f9aa-4480-8160-3a8d227924c5)

Attempted: lcalc

Partial log (click to expand)
```
install -d /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/lib
install -d /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/include/libLfunction
install lcalc /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/bin
install libLfunction.so /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/lib
install -m 644 -t /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/include/libLfunction ../include/*.h
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/lib  /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23/bin
patching script interpreter paths in /nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23
/nix/store/p23skw408wmx4l2wcaw7rqd809yy99zx-lcalc-1.23
```

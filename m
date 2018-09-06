From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.2 -> 1.2.3
Date: Thu, 06 Sep 2018 21:28:24 +0000
Message-ID: <46209.c419247185@nixpkgs.nixlore.dev>
In-Reply-To: <46209@nixpkgs.nixlore.dev>
References: <46209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46209#issuecomment-419247185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46209&attempt_id=db8d2c81-d572-4707-bb1e-5cc1ea055cb1)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/lib/qmmp/Input/libflac.so
shrinking /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/lib/qmmp/Input/libmad.so
shrinking /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/lib/libqmmpui.so.1.2.3
shrinking /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/lib/libqmmp.so.1.2.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/lib  /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3/bin
patching script interpreter paths in /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3
checking for references to /build in /nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3...
postPatchMkspecs
/nix/store/22hi682b555aiwybl0yz111y389a9ddq-qmmp-1.2.3
```

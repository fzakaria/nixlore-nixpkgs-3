From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 03:14:35 +0000
Message-ID: <41162.c392408240@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392408240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=b2beab74-ec5d-4329-9030-aa966c142082)

Attempted: wxhexeditor, exrtools, gnuclad, nix-tour, xrandr-invert-colors

The following builds were skipped because they don't evaluate on x86_64-linux: yi, cura-lulzbot

Partial log (click to expand)
```
shrinking /nix/store/316036ayjwhkhmgcmagw14r4kqx69zjq-wxHexEditor-0.24/bin/wxHexEditor
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/316036ayjwhkhmgcmagw14r4kqx69zjq-wxHexEditor-0.24/bin
patching script interpreter paths in /nix/store/316036ayjwhkhmgcmagw14r4kqx69zjq-wxHexEditor-0.24
checking for references to /build in /nix/store/316036ayjwhkhmgcmagw14r4kqx69zjq-wxHexEditor-0.24...
/nix/store/316036ayjwhkhmgcmagw14r4kqx69zjq-wxHexEditor-0.24
/nix/store/yyqa5i1zf8pqmfayrlsjc6vvhc9s92xn-exrtools-0.4
/nix/store/5yd7lpnxfkmknfqpgpgq5z1m7z58s1ym-gnuclad-0.2.4
/nix/store/fq7s57c0yfc6wrl2l29h4rgk3bnnpl63-nix-tour-0.0.1
/nix/store/ig0ywskm2qqwk4iiadnbhmh8rz0hxdqr-xrandr-invert-colors-0.01
```

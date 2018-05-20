From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-im: init at 4.0.2
Date: Sun, 20 May 2018 02:58:23 +0000
Message-ID: <40803.c390453960@nixpkgs.nixlore.dev>
In-Reply-To: <40803@nixpkgs.nixlore.dev>
References: <40803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40803#issuecomment-390453960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40803&attempt_id=82fdf479-1df4-41fd-a84e-35946b12cc12)

Attempted: libnatpmp, swift-im

Partial log (click to expand)
```
shrinking /nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2/bin/swift-im
shrinking /nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2/bin/swift-open-uri
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2/bin
patching script interpreter paths in /nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2
checking for references to /build in /nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/4j7n8j54hpb0b5paj262yssdpvi7av3x-libnatpmp-20150609
/nix/store/2l409qlmimmwjsvz1dbn3rny5sic0dma-swift-im-4.0.2
```

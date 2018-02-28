From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.0.0 -> 1.1.2
Date: Wed, 28 Feb 2018 02:12:05 +0000
Message-ID: <35915.c369096755@nixpkgs.nixlore.dev>
In-Reply-To: <35915@nixpkgs.nixlore.dev>
References: <35915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35915#issuecomment-369096755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35915&attempt_id=2e0016a8-b0e2-48a8-aef1-5cbdab8fcfbd)

Partial log (click to expand)
```
-- Installing: /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/include/nanomsg/bus.h
-- Installing: /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/bin/nanocat
-- Installing: /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/lib/pkgconfig/nanomsg.pc
-- Installing: /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/lib/libnanomsg.5.1.0.dylib
-- Installing: /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/lib/libnanomsg.dylib
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/lib  /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2/bin
patching script interpreter paths in /nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2
/nix/store/fnxi96fshyc1lww2r17d4cg0f25ns9h0-nanomsg-1.1.2
```

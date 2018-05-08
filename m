From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:46:25 +0000
Message-ID: <35482.c387315234@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387315234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=b21b2d6b-22fb-43b2-b6f0-ba9e310f9883)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a
shrinking /nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a/bin/rrootage
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a
checking for references to /build in /nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a...
/nix/store/1pdm2g9kx1d4p1c812ycjpghx7360b9s-bulletml-0.0.6
/nix/store/vkhpjz1lzk35lblxw3pfbwb0n96i4cby-rrootage-0.23a
```

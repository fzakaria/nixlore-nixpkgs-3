From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.2 -> 2.4.3
Date: Fri, 17 Aug 2018 04:05:45 +0000
Message-ID: <45178.c413751764@nixpkgs.nixlore.dev>
In-Reply-To: <45178@nixpkgs.nixlore.dev>
References: <45178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45178#issuecomment-413751764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45178&attempt_id=c0c9cc80-9d3b-4b39-835e-45d4b7d63a98)

Attempted: owncloud-client

Partial log (click to expand)
```
shrinking /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/lib64/owncloud/libocsync.so.2.4.3
shrinking /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/lib64/libowncloudsync.so.2.4.3
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/lib64  /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/bin
patching script interpreter paths in /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3
checking for references to /build in /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3...
moving /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/lib64/* to /nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3/lib
postPatchMkspecs
postPatchMkspecs
/nix/store/5zd5ghjfhdniyzd5ipzhv76vdp2r918j-owncloud-client-2.4.3
```

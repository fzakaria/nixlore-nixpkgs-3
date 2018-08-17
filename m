From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.12 -> 3.3.14
Date: Fri, 17 Aug 2018 15:56:26 +0000
Message-ID: <45272.c413910082@nixpkgs.nixlore.dev>
In-Reply-To: <45272@nixpkgs.nixlore.dev>
References: <45272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45272#issuecomment-413910082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45272&attempt_id=4e89d9c9-a801-4471-a0b3-21aa64f6865c)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/bin/arangoexport
shrinking /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/bin/arangodump
shrinking /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/bin/arangobench
gzipping man pages under /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/bin  /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/sbin
patching script interpreter paths in /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14
checking for references to /build in /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14...
moving /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/sbin/* to /nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14/bin
/nix/store/324j4sdxy342vxfm1csca0pwpc0z2nhd-arangodb-3.3.14
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xaw3d: 1.6.2 -> 1.6.3
Date: Sat, 23 Jun 2018 11:15:33 +0000
Message-ID: <42417.c399667127@nixpkgs.nixlore.dev>
In-Reply-To: <42417@nixpkgs.nixlore.dev>
References: <42417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42417#issuecomment-399667127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42417&attempt_id=70a442af-964b-44ca-ac46-bdff4e67feb1)

Attempted: Xaw3d

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/mkdir -p '/nix/store/rs1s492iknv2xrbaslxgd5665qjr7i4j-Xaw3d-1.6.3/lib/pkgconfig'
 /nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 644 xaw3d.pc '/nix/store/rs1s492iknv2xrbaslxgd5665qjr7i4j-Xaw3d-1.6.3/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
make[1]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rs1s492iknv2xrbaslxgd5665qjr7i4j-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/rs1s492iknv2xrbaslxgd5665qjr7i4j-Xaw3d-1.6.3
/nix/store/rs1s492iknv2xrbaslxgd5665qjr7i4j-Xaw3d-1.6.3
```

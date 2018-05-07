From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.20 -> 8.13.21
Date: Mon, 07 May 2018 13:12:39 +0000
Message-ID: <40121.c387059950@nixpkgs.nixlore.dev>
In-Reply-To: <40121@nixpkgs.nixlore.dev>
References: <40121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40121#issuecomment-387059950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40121&attempt_id=4521cd77-cb90-42fb-bf4b-1a8271321831)

Attempted: abcm2ps

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21/doc to /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21
shrinking /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21/bin/abcm2ps
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21/bin
patching script interpreter paths in /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21
checking for references to /build in /nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21...
/nix/store/k29z04iy95z243249bjs90r5ca2ql1fb-abcm2ps-8.13.21
```

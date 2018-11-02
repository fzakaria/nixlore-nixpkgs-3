From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update some elementary thirdparty apps
Date: Fri, 02 Nov 2018 20:37:45 +0000
Message-ID: <49560.c435501689@nixpkgs.nixlore.dev>
In-Reply-To: <49560@nixpkgs.nixlore.dev>
References: <49560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560#issuecomment-435501689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49560&attempt_id=a8bb09a5-428a-47b6-a30d-251f9179b977)

Attempted: aesop, bookworm, hashit, nasc, notejot, quilter, regextester, spice-up

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8/bin/com.github.lainsce.quilter
shrinking RPATHs of ELF executables and libraries in /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8
shrinking /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8/bin/.com.github.lainsce.quilter-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8/bin
patching script interpreter paths in /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8
checking for references to /build in /nix/store/9jfyx5hqkk2l6h1yl93g3px32c8kam9v-quilter-1.6.8...
error: build of '/nix/store/g6w344sbkgb3xx73sfph04c66yhqgfcb-bookworm-2018-10-21.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: fix on ARM
Date: Thu, 22 Mar 2018 23:29:54 +0000
Message-ID: <37665.c375490995@nixpkgs.nixlore.dev>
In-Reply-To: <37665@nixpkgs.nixlore.dev>
References: <37665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37665#issuecomment-375490995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37665&attempt_id=49009b42-d9fc-46dd-90fd-a01ad289d696)

Attempted: libgpgerror

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xfvscck0fi3f7kx4210zim9v7whgiv65-libgpg-error-1.28-dev/bin
patching script interpreter paths in /nix/store/xfvscck0fi3f7kx4210zim9v7whgiv65-libgpg-error-1.28-dev
/nix/store/xfvscck0fi3f7kx4210zim9v7whgiv65-libgpg-error-1.28-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
/nix/store/xfvscck0fi3f7kx4210zim9v7whgiv65-libgpg-error-1.28-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xfvscck0fi3f7kx4210zim9v7whgiv65-libgpg-error-1.28-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/anvqy0p2zyk06im4dp8ghy4z2wnj3rj6-libgpg-error-1.28-info
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/anvqy0p2zyk06im4dp8ghy4z2wnj3rj6-libgpg-error-1.28-info
checking for references to /build in /nix/store/anvqy0p2zyk06im4dp8ghy4z2wnj3rj6-libgpg-error-1.28-info...
/nix/store/h1mh5zi6ijcijddwxafkp9fx5md4w6sp-libgpg-error-1.28
```

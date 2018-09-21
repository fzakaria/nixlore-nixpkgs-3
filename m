From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.9 -> 3.7.0
Date: Fri, 21 Sep 2018 00:09:12 +0000
Message-ID: <47082.c423373427@nixpkgs.nixlore.dev>
In-Reply-To: <47082@nixpkgs.nixlore.dev>
References: <47082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47082#issuecomment-423373427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47082&attempt_id=767d6c5d-b937-428e-91dd-578a0b776598)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0
shrinking /nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0/bin/clipgrab
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0/bin
patching script interpreter paths in /nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0
checking for references to /build in /nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0...
/nix/store/3cr3ic8xd5xf34rb9iqmajaxwgwr8qp4-clipgrab-3.7.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.39 -> 0.40
Date: Sun, 14 Oct 2018 01:52:05 +0000
Message-ID: <48360.c429589587@nixpkgs.nixlore.dev>
In-Reply-To: <48360@nixpkgs.nixlore.dev>
References: <48360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48360#issuecomment-429589587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48360&attempt_id=5e67f4bb-4d2d-4a29-832b-b89991a13469)

Attempted: spectre-meltdown-checker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40/bin
patching script interpreter paths in /nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40
/nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40/bin/.spectre-meltdown-checker-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40...
/nix/store/dfdyfvd3vga0gmrg9ppnhybd82l7ry8s-spectre-meltdown-checker-0.40
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.7.1 -> 1.7.2
Date: Tue, 16 Oct 2018 18:54:11 +0000
Message-ID: <48582.c430355896@nixpkgs.nixlore.dev>
In-Reply-To: <48582@nixpkgs.nixlore.dev>
References: <48582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48582#issuecomment-430355896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48582&attempt_id=8bf8536a-f98c-48bd-bd98-6d3fa83bda8e)

Attempted: radare2-cutter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2
shrinking /nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2/bin/Cutter
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2/bin
patching script interpreter paths in /nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2
checking for references to /build in /nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/r0ldscshm6ifr4pg3458p3hhva0nj5gs-radare2-cutter-1.7.2
```

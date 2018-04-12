From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.8.1 -> 0.8.2
Date: Thu, 12 Apr 2018 12:48:32 +0000
Message-ID: <38841.c380793075@nixpkgs.nixlore.dev>
In-Reply-To: <38841@nixpkgs.nixlore.dev>
References: <38841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38841#issuecomment-380793075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38841&attempt_id=a2929494-4423-44d7-8f37-142bbb8bb913)

Attempted: ncmpcpp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ncmpcpp-0.8.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2
shrinking /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2/bin/ncmpcpp
gzipping man pages under /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2/bin
patching script interpreter paths in /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2
checking for references to /build in /nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2...
/nix/store/1k5il0kmx041vcry5mg50msh0zf36x8m-ncmpcpp-0.8.2
```

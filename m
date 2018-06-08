From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.2.1 -> 3.2.2
Date: Fri, 08 Jun 2018 15:43:33 +0000
Message-ID: <41705.c395801975@nixpkgs.nixlore.dev>
In-Reply-To: <41705@nixpkgs.nixlore.dev>
References: <41705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41705#issuecomment-395801975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41705&attempt_id=017e8ab5-6504-4f07-9004-177a006306e1)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2/lib  /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2/bin
patching script interpreter paths in /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2
checking for references to /build in /nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2...
wrapping `/nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2/bin/.guake-wrapped'...
/nix/store/rkgiwphpxfcpimzh5w8x9061zswl7zn6-guake-3.2.2
```

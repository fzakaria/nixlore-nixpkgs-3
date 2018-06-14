From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.11 -> 0.18.12
Date: Thu, 14 Jun 2018 11:52:07 +0000
Message-ID: <42000.c397267510@nixpkgs.nixlore.dev>
In-Reply-To: <42000@nixpkgs.nixlore.dev>
References: <42000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42000#issuecomment-397267510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42000&attempt_id=7da08b12-4d3c-4d72-bb84-1372ea00a28d)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4qk8250h2h53lq4n7i4f88ag3041vwc6-libraw-0.18.12-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qk8250h2h53lq4n7i4f88ag3041vwc6-libraw-0.18.12-dev/lib
patching script interpreter paths in /nix/store/4qk8250h2h53lq4n7i4f88ag3041vwc6-libraw-0.18.12-dev
checking for references to /build in /nix/store/4qk8250h2h53lq4n7i4f88ag3041vwc6-libraw-0.18.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/610nhp53srs65s231kgxgq9l0mxxa14x-libraw-0.18.12-doc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/610nhp53srs65s231kgxgq9l0mxxa14x-libraw-0.18.12-doc
checking for references to /build in /nix/store/610nhp53srs65s231kgxgq9l0mxxa14x-libraw-0.18.12-doc...
/nix/store/a93d1dzw2ngcysj5sb3pj5ih6dcm8a1m-libraw-0.18.12
```

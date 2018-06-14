From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpfm: 4.9.0 -> 4.10.0
Date: Thu, 14 Jun 2018 12:19:56 +0000
Message-ID: <42004.c397274090@nixpkgs.nixlore.dev>
In-Reply-To: <42004@nixpkgs.nixlore.dev>
References: <42004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42004#issuecomment-397274090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42004&attempt_id=8e6b3d6a-e7ac-4946-9414-37bdfaba42d7)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0
shrinking /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0/lib/libpfm.so.4.10.0
gzipping man pages under /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0/lib
patching script interpreter paths in /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0
checking for references to /build in /nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0...
/nix/store/fp94lzia85x7rxrq3bz5h1hn2pjrv1sy-libpfm-4.10.0
```

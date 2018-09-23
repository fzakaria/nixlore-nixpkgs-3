From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 09:33:52 +0000
Message-ID: <47209.c423803572@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423803572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=cadce20b-7b7d-43c2-a86a-240b1586f000)

Attempted: hdf4

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d6xx9yhiql3bbvnwis3fl2xyzsbm4063-hdf-4.2.14-dev
checking for references to /build in /nix/store/d6xx9yhiql3bbvnwis3fl2xyzsbm4063-hdf-4.2.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14
shrinking /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14/lib/libhdf.so.4.2.14
shrinking /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14/lib/libmfhdf.so.4.2.14
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14
checking for references to /build in /nix/store/l2znbc5q7c8b881vmmpcrrnr39yqxn67-hdf-4.2.14...
/nix/store/1kdqz51m1j2v7qn12vzhk3n7ph436wkn-hdf-4.2.14-bin
```

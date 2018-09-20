From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosinfo: 1.1.0 -> 1.2.0
Date: Thu, 20 Sep 2018 19:36:12 +0000
Message-ID: <47041.c423306524@nixpkgs.nixlore.dev>
In-Reply-To: <47041@nixpkgs.nixlore.dev>
References: <47041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47041#issuecomment-423306524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47041&attempt_id=69ebdf8d-02c6-4055-8d89-dbacc5dbf331)

Attempted: libosinfo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h82vyqdq2zjfq2g2ljrz98646c4cjvnb-libosinfo-1.2.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h82vyqdq2zjfq2g2ljrz98646c4cjvnb-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/h82vyqdq2zjfq2g2ljrz98646c4cjvnb-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/h82vyqdq2zjfq2g2ljrz98646c4cjvnb-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6db3qskyj9wdzk7ziymgxwzg75difs3d-libosinfo-1.2.0-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6db3qskyj9wdzk7ziymgxwzg75difs3d-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/6db3qskyj9wdzk7ziymgxwzg75difs3d-libosinfo-1.2.0-devdoc...
/nix/store/gr0rn47ha441956kjrklwnc42lksky2x-libosinfo-1.2.0
```

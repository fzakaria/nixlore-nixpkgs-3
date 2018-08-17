From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsgpack: 2.1.5 -> 3.0.1
Date: Fri, 17 Aug 2018 23:55:12 +0000
Message-ID: <45283.c414015050@nixpkgs.nixlore.dev>
In-Reply-To: <45283@nixpkgs.nixlore.dev>
References: <45283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45283#issuecomment-414015050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45283&attempt_id=9ebb6eb9-8bcf-4453-a040-a4b2d532b1fa)

Attempted: libmsgpack

Partial log (click to expand)
```
-- Installing: /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1
shrinking /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1/lib/libmsgpackc.so.2.0.0
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1/lib
patching script interpreter paths in /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1
checking for references to /build in /nix/store/v723wf6lw7778qx5fk99l0pjh8vq1wb8-libmsgpack-3.0.1...
```

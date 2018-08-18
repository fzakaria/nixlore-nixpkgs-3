From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack: rename from libmsgpack
Date: Sat, 18 Aug 2018 23:33:22 +0000
Message-ID: <45284.c414092648@nixpkgs.nixlore.dev>
In-Reply-To: <45284@nixpkgs.nixlore.dev>
References: <45284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45284#issuecomment-414092648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45284&attempt_id=91ea351c-fef5-452c-9fae-aacaa56d3877)

Attempted: msgpack

Partial log (click to expand)
```
-- Installing: /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1
shrinking /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1/lib/libmsgpackc.so.2.0.0
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1/lib
patching script interpreter paths in /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1
checking for references to /build in /nix/store/5d58nvaizas10qhwsj95ayhym1sr6pif-msgpack-3.0.1...
```

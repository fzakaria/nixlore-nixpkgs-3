From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsgpack: 2.1.5 -> 3.0.1
Date: Fri, 17 Aug 2018 23:55:23 +0000
Message-ID: <45283.c414015067@nixpkgs.nixlore.dev>
In-Reply-To: <45283@nixpkgs.nixlore.dev>
References: <45283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45283#issuecomment-414015067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45283&attempt_id=33b3d52f-3e61-406f-820f-2e464fe807cb)

Attempted: libmsgpack

Partial log (click to expand)
```
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/include/msgpack/zone_decl.hpp
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib/pkgconfig/msgpack.pc
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-targets.cmake
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-targets-release.cmake
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config.cmake
-- Installing: /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib/cmake/msgpack/msgpack-config-version.cmake
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1/lib
patching script interpreter paths in /nix/store/l9w154rkrlkmi8r943k11xvn3r4xs271-libmsgpack-3.0.1
```

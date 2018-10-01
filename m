From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost fiber fix #47537
Date: Mon, 01 Oct 2018 21:01:24 +0000
Message-ID: <47540.c426061499@nixpkgs.nixlore.dev>
In-Reply-To: <47540@nixpkgs.nixlore.dev>
References: <47540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47540#issuecomment-426061499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47540&attempt_id=f5404e1d-ed77-4548-a171-ade2ec49e518)

Attempted: boost

Partial log (click to expand)
```
shrinking /nix/store/c93iiccfki12bl3pz2dzi687mwq41757-boost-1.67_0/lib/libboost_iostreams.so.1.67.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c93iiccfki12bl3pz2dzi687mwq41757-boost-1.67_0/lib
patching script interpreter paths in /nix/store/c93iiccfki12bl3pz2dzi687mwq41757-boost-1.67_0
checking for references to /build in /nix/store/c93iiccfki12bl3pz2dzi687mwq41757-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/hqgnf81zq9hmxwbb8acl2vpi1s4pn7cc-boost-1.67_0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqgnf81zq9hmxwbb8acl2vpi1s4pn7cc-boost-1.67_0-dev
checking for references to /build in /nix/store/hqgnf81zq9hmxwbb8acl2vpi1s4pn7cc-boost-1.67_0-dev...
/nix/store/c93iiccfki12bl3pz2dzi687mwq41757-boost-1.67_0
```

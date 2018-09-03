From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix pkg-config alias name
Date: Mon, 03 Sep 2018 22:20:44 +0000
Message-ID: <46016.c418199596@nixpkgs.nixlore.dev>
In-Reply-To: <46016@nixpkgs.nixlore.dev>
References: <46016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46016#issuecomment-418199596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46016&attempt_id=477f9f06-1027-4d29-8b12-d95e7569b094)

Attempted: openblas

Partial log (click to expand)
```
Generating OpenBLASConfigVersion.cmake in /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1/lib/cmake/openblas
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1
shrinking /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1/lib/libopenblasp-r0.3.1.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1/lib  /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1
checking for references to /build in /nix/store/kdydfbazf3smj2s7w3kgc3n8rs4da1gr-openblas-0.3.1...
```

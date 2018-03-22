From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Thu, 22 Mar 2018 23:38:28 +0000
Message-ID: <37668.c375492433@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375492433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=8980dde6-6151-47da-9c98-1feaf324abf6)

Attempted: libvpx

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y6y5i79vpxardbf537223yzi6jfzh6h2-libvpx-1.7.0-dev/lib
patching script interpreter paths in /nix/store/y6y5i79vpxardbf537223yzi6jfzh6h2-libvpx-1.7.0-dev
checking for references to /build in /nix/store/y6y5i79vpxardbf537223yzi6jfzh6h2-libvpx-1.7.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vnrkghhdfrychgbnz3l123w3aaigws9g-libvpx-1.7.0
shrinking /nix/store/vnrkghhdfrychgbnz3l123w3aaigws9g-libvpx-1.7.0/lib/libvpx.so.5.0.0
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnrkghhdfrychgbnz3l123w3aaigws9g-libvpx-1.7.0/lib
patching script interpreter paths in /nix/store/vnrkghhdfrychgbnz3l123w3aaigws9g-libvpx-1.7.0
checking for references to /build in /nix/store/vnrkghhdfrychgbnz3l123w3aaigws9g-libvpx-1.7.0...
/nix/store/50gvj1b68gqylczp4212wpdf9g8l00ij-libvpx-1.7.0-bin
```

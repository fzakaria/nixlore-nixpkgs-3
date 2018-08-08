From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.77 -> 0.78
Date: Wed, 08 Aug 2018 21:25:25 +0000
Message-ID: <44762.c411557620@nixpkgs.nixlore.dev>
In-Reply-To: <44762@nixpkgs.nixlore.dev>
References: <44762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44762#issuecomment-411557620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44762&attempt_id=f86864f5-a5a4-4d1c-99e8-19d86cb0a7ef)

Attempted: jimtcl

Partial log (click to expand)
```
cp jim-config.h /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/include
mkdir -p /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/bin
cp build-jim-ext /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/bin
mkdir -p /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/lib/pkgconfig
cp jimtcl.pc /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/lib/pkgconfig
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/lib  /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78/bin
patching script interpreter paths in /nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78
/nix/store/map1vj5x8isq2r6qx8wdrhr9zajy1cz7-jimtcl-0.78
```

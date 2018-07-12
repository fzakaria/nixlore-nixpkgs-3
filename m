From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: "backport" another patch, fix crash w/Go and Octave
Date: Thu, 12 Jul 2018 17:54:28 +0000
Message-ID: <43423.c404596429@nixpkgs.nixlore.dev>
In-Reply-To: <43423@nixpkgs.nixlore.dev>
References: <43423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43423#issuecomment-404596429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43423&attempt_id=06b82bce-41af-4fad-8b1a-6b52104e931f)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1
shrinking /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1/lib/libopenblasp-r0.3.1.so
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1/lib  /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1
checking for references to /build in /nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1...
/nix/store/y34hp5sbkhfm9p1hs4s9mmars2a7wzcs-openblas-0.3.1
```

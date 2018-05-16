From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: init at 1.0
Date: Wed, 16 May 2018 15:47:50 +0000
Message-ID: <40596.c389568309@nixpkgs.nixlore.dev>
In-Reply-To: <40596@nixpkgs.nixlore.dev>
References: <40596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40596#issuecomment-389568309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40596&attempt_id=d36c0ee9-ee31-4749-9ec7-e799bf1490db)

Attempted: dyncall

Partial log (click to expand)
```
cp libdynload_s.a /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0/lib
cp /build/dyncall-1.0/./dynload/dynload.h  /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0/include
make[1]: Leaving directory '/build/dyncall-1.0/dynload'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0/lib
patching script interpreter paths in /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0
checking for references to /build in /nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0...
/nix/store/wyhbk489cxxz1inql33n8kvdz86w2pas-dyncall-1.0
```

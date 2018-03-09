From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.0 -> 3.3.1
Date: Fri, 09 Mar 2018 13:35:30 +0000
Message-ID: <36643.c371813428@nixpkgs.nixlore.dev>
In-Reply-To: <36643@nixpkgs.nixlore.dev>
References: <36643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36643#issuecomment-371813428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36643&attempt_id=cea9e0a1-5d94-4a1d-aea7-679693ebe562)

Partial log (click to expand)
```
shrinking /nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1/lib/libosdCPU.so.3.3.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1/lib  /nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1/bin
patching script interpreter paths in /nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1
checking for references to /build in /nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/2lfxbpk8bpv42svjhx99bkn15skxyc20-opensubdiv-3.3.1-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2lfxbpk8bpv42svjhx99bkn15skxyc20-opensubdiv-3.3.1-dev
checking for references to /build in /nix/store/2lfxbpk8bpv42svjhx99bkn15skxyc20-opensubdiv-3.3.1-dev...
/nix/store/h4ybhv5sa89jywz5nvnb2m981pmamps3-opensubdiv-3.3.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lua: define packages for 5.3.x; update lpeg module
Date: Sat, 21 Jul 2018 19:12:23 +0000
Message-ID: <43141.c406817598@nixpkgs.nixlore.dev>
In-Reply-To: <43141@nixpkgs.nixlore.dev>
References: <43141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43141#issuecomment-406817598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43141&attempt_id=fd4a5076-fc46-45a1-b21c-2ffa9db8f578)

Attempted: lua53Packages.lpeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lpeg-1.0.1'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1
shrinking /nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1/lib/lua/5.3/lpeg.so
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1/lib
patching script interpreter paths in /nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1
checking for references to /build in /nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1...
/nix/store/afwf82mzvjdwdbm4l2n15m3p6a0al2b5-lua5.3-lpeg-1.0.1
```

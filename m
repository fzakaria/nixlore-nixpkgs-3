From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.2 -> 3.5.3
Date: Thu, 26 Apr 2018 19:15:26 +0000
Message-ID: <39539.c384758888@nixpkgs.nixlore.dev>
In-Reply-To: <39539@nixpkgs.nixlore.dev>
References: <39539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39539#issuecomment-384758888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39539&attempt_id=53f76119-3a71-4f40-9141-018fc71dc691)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.3'
make[1]: Leaving directory '/build/libsass-3.5.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3
shrinking /nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3/lib/libsass.so.1.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3/lib
patching script interpreter paths in /nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3
checking for references to /build in /nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3...
/nix/store/mp09kp6kk1mnb0m6szp8r8cjswpky236-libsass-3.5.3
```

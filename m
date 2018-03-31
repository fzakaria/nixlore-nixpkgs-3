From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 13:52:46 +0000
Message-ID: <38206.c377694596@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377694596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=6d1c6553-b044-4fbb-973e-0de944afecce)

Attempted: libdvdcss

Partial log (click to expand)
```
 /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c -m 644 src/dvdcss/dvdcss.h src/dvdcss/version.h '/nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2/include/dvdcss'
make[1]: Leaving directory '/build/libdvdcss-1.4.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2
shrinking /nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2/lib/libdvdcss.so.2.2.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2/lib
patching script interpreter paths in /nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2
checking for references to /build in /nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2...
/nix/store/53nk6z0gc3mvmj3dy5pz5rka1w0z4ci4-libdvdcss-1.4.2
```

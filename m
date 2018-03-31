From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 13:51:31 +0000
Message-ID: <38206.c377694515@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377694515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=4c4e4e3c-d550-4820-8bc6-e692d4021af5)

Attempted: libdvdcss

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 src/dvdcss/dvdcss.h src/dvdcss/version.h '/nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2/include/dvdcss'
make[1]: Leaving directory '/build/libdvdcss-1.4.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2
shrinking /nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2/lib/libdvdcss.so.2.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2/lib
patching script interpreter paths in /nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2
checking for references to /build in /nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2...
/nix/store/jvwdwd6pqy6c7c0v74hy4s5mwvdr9qz2-libdvdcss-1.4.2
```

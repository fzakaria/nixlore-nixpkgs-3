From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 11:26:43 +0000
Message-ID: <38206.c377686252@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377686252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=3bd856b1-7b03-4bff-9a06-6ee3e4b80519)

Attempted: libdvdcss

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 src/dvdcss/dvdcss.h src/dvdcss/version.h '/nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2/include/dvdcss'
make[1]: Leaving directory '/tmp/nix-build-libdvdcss-1.4.2.drv-0/libdvdcss-1.4.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2
shrinking /nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2/lib/libdvdcss.so.2.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2/lib
patching script interpreter paths in /nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2
checking for references to /tmp/nix-build-libdvdcss-1.4.2.drv-0 in /nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2...
/nix/store/4fb959a9v1a5nv65smypcp3vxk3j1jhl-libdvdcss-1.4.2
```

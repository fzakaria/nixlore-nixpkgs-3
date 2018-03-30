From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Fri, 30 Mar 2018 03:10:25 +0000
Message-ID: <38097.c377433568@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377433568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38097&attempt_id=8294f599-eab4-49f3-a30b-9ae454298a84)

Attempted: diffoscope

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk10

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91
gzipping man pages under /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91/lib  /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91/bin
patching script interpreter paths in /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91
checking for references to /build in /nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91...
wrapping `/nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91/bin/diffoscope'...
/nix/store/2yrjbjzmm4hhj5l2rxvb8b32dfdl5kyj-diffoscope-91
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newt: 0.52.15 -> 0.52.20
Date: Sun, 04 Mar 2018 18:13:16 +0000
Message-ID: <35919.c370250369@nixpkgs.nixlore.dev>
In-Reply-To: <35919@nixpkgs.nixlore.dev>
References: <35919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35919#issuecomment-370250369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35919&attempt_id=ca18ec8c-3054-45a8-be19-d0db351f7f15)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20
shrinking /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20/bin/whiptail
shrinking /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20/lib/libnewt.so.0.52.20
gzipping man pages under /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20/lib  /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20/bin
patching script interpreter paths in /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20
checking for references to /build in /nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20...
/nix/store/885qxglrc9mhyhbazh4n7vjzx2mfs4m3-newt-0.52.20
```

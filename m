From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria: 1.33.1 -> 1.34.0
Date: Thu, 17 May 2018 19:54:47 +0000
Message-ID: <40698.c389989179@nixpkgs.nixlore.dev>
In-Reply-To: <40698@nixpkgs.nixlore.dev>
References: <40698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40698#issuecomment-389989179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40698&attempt_id=f2bc1ff7-08d0-4651-b5b3-867f05a8ccef)

Attempted: aria

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0
shrinking /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0/bin/aria2c
gzipping man pages under /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0
checking for references to /build in /nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0...
/nix/store/f0hppn5vc107wkq50cr0g4ynjb791g3g-aria2-1.34.0
```

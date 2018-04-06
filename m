From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 21:05:55 +0000
Message-ID: <38528.c379378779@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379378779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=af372026-8466-4882-86d8-81ee3eb1931b)

Attempted: libedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/wicw1sz7qq291jm3zzszjimbwmcwqqv6-libedit-20170329-3.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wicw1sz7qq291jm3zzszjimbwmcwqqv6-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/wicw1sz7qq291jm3zzszjimbwmcwqqv6-libedit-20170329-3.1
checking for references to /build in /nix/store/wicw1sz7qq291jm3zzszjimbwmcwqqv6-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/bskrr796ridvpsv49swrk8vxlmk4wpr6-libedit-20170329-3.1-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bskrr796ridvpsv49swrk8vxlmk4wpr6-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/bskrr796ridvpsv49swrk8vxlmk4wpr6-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/bskrr796ridvpsv49swrk8vxlmk4wpr6-libedit-20170329-3.1-dev...
```

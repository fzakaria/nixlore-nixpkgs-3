From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich2: 3.2.1 -> 3.3b1
Date: Wed, 21 Mar 2018 01:57:24 +0000
Message-ID: <37516.c374814542@nixpkgs.nixlore.dev>
In-Reply-To: <37516@nixpkgs.nixlore.dev>
References: <37516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37516#issuecomment-374814542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37516&attempt_id=3b7dbda9-d085-46d9-aaa1-a6e9428f3d92)

Attempted: mpich2

Partial log (click to expand)
```
shrinking /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/bin/hydra_nameserver
shrinking /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/bin/hydra_persist
shrinking /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/lib/libmpifort.so.0.0.0
shrinking /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/lib/libmpicxx.so.0.0.0
shrinking /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/lib/libmpi.so.0.0.0
gzipping man pages under /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/lib  /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1/bin
patching script interpreter paths in /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1
checking for references to /tmp/nix-build-mpich-3.3b1.drv-0 in /nix/store/xmp1026d9gjmisf4z5fcwiw0iis1c49w-mpich-3.3b1...
```

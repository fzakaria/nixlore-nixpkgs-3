From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 09:12:50 +0000
Message-ID: <38289.c377773656@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377773656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38289&attempt_id=5ed128e5-79a9-4365-a527-3dda89582696)

Attempted: lmdb

Partial log (click to expand)
```
shrinking /nix/store/95kzq0gkhpfa8hv8xr6s5biww2qkckl9-lmdb-0.9.22/lib/liblmdb.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/95kzq0gkhpfa8hv8xr6s5biww2qkckl9-lmdb-0.9.22/lib
patching script interpreter paths in /nix/store/95kzq0gkhpfa8hv8xr6s5biww2qkckl9-lmdb-0.9.22
checking for references to /tmp/nix-build-lmdb-0.9.22.drv-0 in /nix/store/95kzq0gkhpfa8hv8xr6s5biww2qkckl9-lmdb-0.9.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/xhfawna44rzarcz3h93hd47mhg05ns3a-lmdb-0.9.22-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhfawna44rzarcz3h93hd47mhg05ns3a-lmdb-0.9.22-dev/lib
patching script interpreter paths in /nix/store/xhfawna44rzarcz3h93hd47mhg05ns3a-lmdb-0.9.22-dev
checking for references to /tmp/nix-build-lmdb-0.9.22.drv-0 in /nix/store/xhfawna44rzarcz3h93hd47mhg05ns3a-lmdb-0.9.22-dev...
```

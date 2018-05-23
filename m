From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 15:05:43 +0000
Message-ID: <40995.c391381881@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391381881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40995&attempt_id=301e3d79-1962-407e-8c51-90f0c076927a)

Attempted: fplll

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1
shrinking /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/bin/latsieve
shrinking /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/bin/latticegen
shrinking /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/bin/fplll
shrinking /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/lib/libfplll.so.5.0.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/lib  /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1/bin
patching script interpreter paths in /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1
checking for references to /build in /nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1...
/nix/store/ss672gnmaa8w0zzqjhjbk1qdijhd0bkv-fplll-5.2.1
```

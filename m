From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifskope: 1.1.3 -> 2.0.dev7
Date: Sun, 17 Jun 2018 23:34:50 +0000
Message-ID: <42143.c397913935@nixpkgs.nixlore.dev>
In-Reply-To: <42143@nixpkgs.nixlore.dev>
References: <42143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42143#issuecomment-397913935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42143&attempt_id=a21010d0-9539-463a-b6f3-8956525a67c8)

Attempted: nifskope

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7
shrinking /nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7/bin/.NifSkope-wrapped
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7/bin
patching script interpreter paths in /nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7
checking for references to /build in /nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/fsy4rznd78zqrj6lkm861abfslzzngqw-nifskope-2.0.dev7
```

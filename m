From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.17 -> 1.18
Date: Fri, 07 Sep 2018 06:41:34 +0000
Message-ID: <46285.c419339146@nixpkgs.nixlore.dev>
In-Reply-To: <46285@nixpkgs.nixlore.dev>
References: <46285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46285#issuecomment-419339146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46285&attempt_id=3a22ddab-ff6d-43d1-a5a3-4ca642557a00)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/bin/gdbm_load
shrinking /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/bin/gdbmtool
shrinking /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/bin/gdbm_dump
shrinking /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/share/man/
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/lib  /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18/bin
patching script interpreter paths in /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18
checking for references to /build in /nix/store/1dpsq14b59ldxd8i53rxjq986slihzqf-gdbm-1.18...
```

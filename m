From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14.1 -> 1.15
Date: Tue, 19 Jun 2018 20:18:30 +0000
Message-ID: <42263.c398531405@nixpkgs.nixlore.dev>
In-Reply-To: <42263@nixpkgs.nixlore.dev>
References: <42263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42263#issuecomment-398531405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42263&attempt_id=836fc615-1993-4149-af6d-09baacc3b869)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/bin/gdbm_load
shrinking /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/bin/gdbmtool
shrinking /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/bin/gdbm_dump
shrinking /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/lib  /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15/bin
patching script interpreter paths in /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15
checking for references to /build in /nix/store/iqrbwyvkrjl67hcm20jf1izrx5dwbkdx-gdbm-1.15...
```

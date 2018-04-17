From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.15 -> 4.16
Date: Tue, 17 Apr 2018 10:03:28 +0000
Message-ID: <39052.c381931460@nixpkgs.nixlore.dev>
In-Reply-To: <39052@nixpkgs.nixlore.dev>
References: <39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39052#issuecomment-381931460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39052&attempt_id=33e49dcf-cf10-4d62-8a2a-2ba7aacc02b5)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16
shrinking /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16/sbin/ethtool
gzipping man pages under /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16/sbin
patching script interpreter paths in /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16
checking for references to /build in /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16...
moving /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16/sbin/* to /nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16/bin
/nix/store/gaiqa1ygxahd49bpb8zzc7fp4i1mml63-ethtool-4.16
```

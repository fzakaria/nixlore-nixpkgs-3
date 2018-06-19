From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: 2.7.0 -> 2.7.1
Date: Tue, 19 Jun 2018 13:01:50 +0000
Message-ID: <42218.c398390543@nixpkgs.nixlore.dev>
In-Reply-To: <42218@nixpkgs.nixlore.dev>
References: <42218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42218#issuecomment-398390543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42218&attempt_id=30d7a929-493a-4960-9559-97b33f705f4f)

Attempted: avidemux

Partial log (click to expand)
```
shrinking /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/lib64/libADM_coreAudioDevice6.so
shrinking /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/bin/.avidemux3_cli-wrapped
shrinking /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/bin/.avidemux3_qt5-wrapped
shrinking /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/bin/.avidemux3_jobs_qt5-wrapped
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/lib64  /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/bin
patching script interpreter paths in /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1
checking for references to /build in /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1...
moving /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/lib64/* to /nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1/lib
/nix/store/z2nf1vfvs180wv7dwm6d0c62r0bczjjq-avidemux-2.7.1
```

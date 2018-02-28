From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reiser4progs: 1.1.0 -> 1.2.1
Date: Wed, 28 Feb 2018 03:52:01 +0000
Message-ID: <35995.c369112970@nixpkgs.nixlore.dev>
In-Reply-To: <35995@nixpkgs.nixlore.dev>
References: <35995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35995#issuecomment-369112970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35995&attempt_id=66876f2a-8ae5-42f9-851d-2d614831fe87)

Partial log (click to expand)
```
shrinking /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/sbin/measurefs.reiser4
shrinking /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/lib/librepair-1.2.so.1.0.0
shrinking /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/lib/libreiser4-1.2.so.1.0.0
shrinking /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/lib/libreiser4-minimal-1.2.so.1.0.0
gzipping man pages under /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/lib  /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/sbin 
patching script interpreter paths in /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1
checking for references to /tmp/nix-build-reiser4progs-1.2.1.drv-0 in /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1...
moving /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/sbin/* to /nix/store/frv798x9wv35ia6733bpwvq94w2mp9hm-reiser4progs-1.2.1/bin
```

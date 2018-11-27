From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.7 -> 4.1.8 (security)
Date: Tue, 27 Nov 2018 20:12:43 +0000
Message-ID: <51138.c442200630@nixpkgs.nixlore.dev>
In-Reply-To: <51138@nixpkgs.nixlore.dev>
References: <51138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51138#issuecomment-442200630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51138&attempt_id=8565d704-be27-4fe4-85c8-92e7924584c3)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8
shrinking /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/sbin/pdns_recursor
shrinking /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/bin/rec_control
gzipping man pages under /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/bin  /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/sbin
patching script interpreter paths in /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8
checking for references to /build in /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8...
moving /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/sbin/* to /nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8/bin
/nix/store/1vjnkiixy7zyag8dhyz76ky3mh3j6ykx-pdns-recursor-4.1.8
```

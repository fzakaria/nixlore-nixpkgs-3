From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.2 -> 4.1.3
Date: Thu, 24 May 2018 20:13:20 +0000
Message-ID: <41049.c391844438@nixpkgs.nixlore.dev>
In-Reply-To: <41049@nixpkgs.nixlore.dev>
References: <41049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41049#issuecomment-391844438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41049&attempt_id=40eb54d4-1032-4efe-8dcb-a4ac58a8118c)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3
shrinking /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/sbin/pdns_recursor
shrinking /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/bin/rec_control
gzipping man pages under /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/bin  /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/sbin
patching script interpreter paths in /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3
checking for references to /build in /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3...
moving /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/sbin/* to /nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3/bin
/nix/store/0slzpylrkwl2i285nwbwqx0c5w8s8c91-pdns-recursor-4.1.3
```

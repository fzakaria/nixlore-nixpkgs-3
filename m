From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvd-vr: init at 0.9.7
Date: Mon, 19 Nov 2018 13:21:48 +0000
Message-ID: <50626.c439890520@nixpkgs.nixlore.dev>
In-Reply-To: <50626@nixpkgs.nixlore.dev>
References: <50626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50626#issuecomment-439890520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50626&attempt_id=982f6cf1-444e-414e-b25f-be9c0009eb58)

Attempted: dvd-vr

Partial log (click to expand)
```
gzip -c man/dvd-vr.1 > /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7/share/man/man1/dvd-vr.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7
shrinking /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7/bin/dvd-vr
gzipping man pages under /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7/bin
patching script interpreter paths in /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7
checking for references to /build in /nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7...
/nix/store/m5cjrcpf88dsqavkannnqwhw8v1pkhz3-dvd-vr-0.9.7
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorevision: 1.20 -> 1.21
Date: Sun, 25 Feb 2018 11:33:19 +0000
Message-ID: <35525.c368302007@nixpkgs.nixlore.dev>
In-Reply-To: <35525@nixpkgs.nixlore.dev>
References: <35525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35525#issuecomment-368302007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35525&attempt_id=9e7ad287-0e5c-4080-b286-b63d03c41252)

Partial log (click to expand)
```
install -m 644 autorevision.1.gz "/nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21/share/man/man1/autorevision.1.gz"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21
gzipping man pages under /nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21/bin
patching script interpreter paths in /nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21
/nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21/bin/autorevision: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21...
/nix/store/fk56sascn5mcmh0m6g5fywr8vrmjcq0x-autorevision-1.21
```

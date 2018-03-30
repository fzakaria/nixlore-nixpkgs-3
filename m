From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some downloads in release-18.03 branch
Date: Fri, 30 Mar 2018 07:20:21 +0000
Message-ID: <38113.c377464482@nixpkgs.nixlore.dev>
In-Reply-To: <38113@nixpkgs.nixlore.dev>
References: <38113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38113#issuecomment-377464482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38113&attempt_id=c1fccc86-9e9e-4ce3-a90c-3854aa293ff1)

Attempted: cups

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s4mvdgnp3c91rkfffs1sjzfiyibwmv80-cups-2.2.6-dev/bin
patching script interpreter paths in /nix/store/s4mvdgnp3c91rkfffs1sjzfiyibwmv80-cups-2.2.6-dev
/nix/store/s4mvdgnp3c91rkfffs1sjzfiyibwmv80-cups-2.2.6-dev/bin/cups-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/s4mvdgnp3c91rkfffs1sjzfiyibwmv80-cups-2.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1vh2lx16zw6ikgqliizp2c6bx4v93cx5-cups-2.2.6-man
gzipping man pages under /nix/store/1vh2lx16zw6ikgqliizp2c6bx4v93cx5-cups-2.2.6-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1vh2lx16zw6ikgqliizp2c6bx4v93cx5-cups-2.2.6-man
checking for references to /build in /nix/store/1vh2lx16zw6ikgqliizp2c6bx4v93cx5-cups-2.2.6-man...
/nix/store/h2ipy7ahnjzhpji0xizzk66935w47nyr-cups-2.2.6
```

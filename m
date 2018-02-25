From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.12.6 -> 1.13.9
Date: Sun, 25 Feb 2018 18:29:04 +0000
Message-ID: <35563.c368332181@nixpkgs.nixlore.dev>
In-Reply-To: <35563@nixpkgs.nixlore.dev>
References: <35563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35563#issuecomment-368332181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35563&attempt_id=386da705-08b5-4dbf-a160-aff851b1a5c0)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/tmp/nix-build-bindfs-1.13.9.drv-0/bindfs-1.13.9'
make[1]: Leaving directory '/tmp/nix-build-bindfs-1.13.9.drv-0/bindfs-1.13.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9
shrinking /nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9/bin/bindfs
gzipping man pages under /nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9/share/man/
patching script interpreter paths in /nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9
checking for references to /tmp/nix-build-bindfs-1.13.9.drv-0 in /nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9...
/nix/store/56lvl3w77zgwsk1v618bklq10aq7fp17-bindfs-1.13.9
```

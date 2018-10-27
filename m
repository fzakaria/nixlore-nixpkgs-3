From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.1 -> 2.8.2
Date: Sat, 27 Oct 2018 17:40:47 +0000
Message-ID: <49293.c433640613@nixpkgs.nixlore.dev>
In-Reply-To: <49293@nixpkgs.nixlore.dev>
References: <49293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49293#issuecomment-433640613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49293&attempt_id=80f78cc7-dad5-446c-be81-160701391221)

Attempted: libressl_2_8

Partial log (click to expand)
```
gzipping man pages under /nix/store/mhlivbnkmq2w07nix9liw7bbxdzx5k6z-libressl-2.8.2-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mhlivbnkmq2w07nix9liw7bbxdzx5k6z-libressl-2.8.2-man
checking for references to /build in /nix/store/mhlivbnkmq2w07nix9liw7bbxdzx5k6z-libressl-2.8.2-man...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
Moving /nix/store/9wjc411k8szv3d7rwywjmvgr311pvvsk-libressl-2.8.2-bin/bin/nc to /nix/store/jrgp0n2y3n6w7fv4731dxc6a3fi676dz-libressl-2.8.2-nc/bin/nc
rmdir: failed to remove '/nix/store/9wjc411k8szv3d7rwywjmvgr311pvvsk-libressl-2.8.2-bin/bin': Directory not empty
Moving /nix/store/mhlivbnkmq2w07nix9liw7bbxdzx5k6z-libressl-2.8.2-man/share/man/man1/nc.1.gz to /nix/store/jrgp0n2y3n6w7fv4731dxc6a3fi676dz-libressl-2.8.2-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/mhlivbnkmq2w07nix9liw7bbxdzx5k6z-libressl-2.8.2-man/share/man/man1': Directory not empty
/nix/store/9wjc411k8szv3d7rwywjmvgr311pvvsk-libressl-2.8.2-bin
```

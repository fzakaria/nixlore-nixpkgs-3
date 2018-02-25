From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.12.6 -> 1.13.9
Date: Sun, 25 Feb 2018 17:54:17 +0000
Message-ID: <35563.c368329533@nixpkgs.nixlore.dev>
In-Reply-To: <35563@nixpkgs.nixlore.dev>
References: <35563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35563#issuecomment-368329533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35563&attempt_id=97cce184-9a7e-4890-ae99-55d444438014)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/bindfs-1.13.9'
make[1]: Leaving directory '/build/bindfs-1.13.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9
shrinking /nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9/bin/bindfs
gzipping man pages under /nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9/share/man/
patching script interpreter paths in /nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9
checking for references to /build in /nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9...
/nix/store/x6hivnd78i3qydla032a2g4l876c3yvp-bindfs-1.13.9
```

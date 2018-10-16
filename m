From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.13.9 -> 1.13.10
Date: Tue, 16 Oct 2018 11:55:21 +0000
Message-ID: <48556.c430208740@nixpkgs.nixlore.dev>
In-Reply-To: <48556@nixpkgs.nixlore.dev>
References: <48556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48556#issuecomment-430208740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48556&attempt_id=780772e9-e128-4956-abdb-d9fd946a7670)

Attempted: bindfs

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/bindfs-1.13.10'
make[1]: Leaving directory '/build/bindfs-1.13.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10
shrinking /nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10/bin/bindfs
gzipping man pages under /nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10/share/man/
patching script interpreter paths in /nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10
checking for references to /build in /nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10...
/nix/store/mgy9fp92146z21hxggdv1q8wx2m8r3mb-bindfs-1.13.10
```

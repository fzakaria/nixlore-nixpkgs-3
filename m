From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.13.9 -> 1.13.10
Date: Tue, 16 Oct 2018 11:57:59 +0000
Message-ID: <48556.c430209488@nixpkgs.nixlore.dev>
In-Reply-To: <48556@nixpkgs.nixlore.dev>
References: <48556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48556#issuecomment-430209488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48556&attempt_id=310bf4bd-3461-49dd-9cb3-131e6c070c5c)

Attempted: bindfs

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/bindfs-1.13.10'
make[1]: Leaving directory '/build/bindfs-1.13.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10
shrinking /nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10/bin/bindfs
gzipping man pages under /nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10/share/man/
patching script interpreter paths in /nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10
checking for references to /build in /nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10...
/nix/store/hkm9xscmig4zi174vdcig6fpwd2mi4r1-bindfs-1.13.10
```

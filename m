From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.11 -> 1.3.15
Date: Wed, 28 Feb 2018 04:42:11 +0000
Message-ID: <36049.c369119797@nixpkgs.nixlore.dev>
In-Reply-To: <36049@nixpkgs.nixlore.dev>
References: <36049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36049#issuecomment-369119797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36049&attempt_id=1a84e35e-3930-48cb-9660-b5d6cff7560a)

Partial log (click to expand)
```
shrinking /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/bin/tdbbackup
shrinking /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/bin/tdbtool
shrinking /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/lib/libtdb.so.1.3.15
shrinking /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/lib/python2.7/site-packages/tdb.so
gzipping man pages under /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/lib  /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15/bin 
patching script interpreter paths in /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15
checking for references to /tmp/nix-build-tdb-1.3.15.drv-0 in /nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15...
/nix/store/3dmmnilw4rsyrnz164vy04advblps0h5-tdb-1.3.15
```

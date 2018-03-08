From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squishyball: fix w/new ncurses
Date: Thu, 08 Mar 2018 00:26:39 +0000
Message-ID: <36464.c371334369@nixpkgs.nixlore.dev>
In-Reply-To: <36464@nixpkgs.nixlore.dev>
References: <36464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36464#issuecomment-371334369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36464&attempt_id=ee39f14a-e363-41e9-9764-c543d443543d)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-squishyball-19580.drv-0/squishyball-r19580'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580
shrinking /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580/bin/squishyball
gzipping man pages under /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580/bin 
patching script interpreter paths in /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580
checking for references to /tmp/nix-build-squishyball-19580.drv-0 in /nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580...
/nix/store/s3pfkpy1hlprz0w3amkablmzcm6bqy46-squishyball-19580
```

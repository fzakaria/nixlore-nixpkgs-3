From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add openconnect pa
Date: Sat, 17 Nov 2018 20:14:51 +0000
Message-ID: <50513.c439644591@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513#issuecomment-439644591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50513&attempt_id=4030a2b2-e09b-464d-9b30-fce1c8867579)

Attempted: openconnect_pa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08/lib  /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08/sbin
patching script interpreter paths in /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08
checking for references to /build in /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08...
moving /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08/sbin/* to /nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/4y6did8px6h0k0caziqq4rs9796q1yg4-openconnect_pa-unstable-2018-10-08-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4y6did8px6h0k0caziqq4rs9796q1yg4-openconnect_pa-unstable-2018-10-08-dev/lib
patching script interpreter paths in /nix/store/4y6did8px6h0k0caziqq4rs9796q1yg4-openconnect_pa-unstable-2018-10-08-dev
checking for references to /build in /nix/store/4y6did8px6h0k0caziqq4rs9796q1yg4-openconnect_pa-unstable-2018-10-08-dev...
/nix/store/jmwsh63793kp56y7h4kwkj8pl67ws25m-openconnect_pa-unstable-2018-10-08
```

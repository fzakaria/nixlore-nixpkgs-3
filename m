From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: init at 2018-10-20
Date: Wed, 24 Oct 2018 17:31:33 +0000
Message-ID: <49052.c432754276@nixpkgs.nixlore.dev>
In-Reply-To: <49052@nixpkgs.nixlore.dev>
References: <49052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49052#issuecomment-432754276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49052&attempt_id=e15d1283-c3c0-4b66-a93b-bf922a615aa3)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20
shrinking /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20/bin/dmrconfig
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20/bin
patching script interpreter paths in /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20
checking for references to /build in /nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20...
/nix/store/h0qfidxf8j23rn00ydr198mbdggcf0pv-dmrconfig-2018-10-20
```

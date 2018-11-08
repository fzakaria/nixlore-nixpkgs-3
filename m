From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dmrconfig module udev rules
Date: Thu, 08 Nov 2018 07:51:05 +0000
Message-ID: <49876.c436903547@nixpkgs.nixlore.dev>
In-Reply-To: <49876@nixpkgs.nixlore.dev>
References: <49876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49876#issuecomment-436903547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49876&attempt_id=c033e20a-2208-49b8-81b0-6064a64abbc5)

Attempted: dmrconfig

Partial log (click to expand)
```
installing
install -c -s dmrconfig /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07
shrinking /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07/bin/dmrconfig
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07/lib  /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07/bin
patching script interpreter paths in /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07
checking for references to /build in /nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07...
/nix/store/1132xk64yx5c30i57hjaz1kqm6zwiz41-dmrconfig-2018-11-07
```

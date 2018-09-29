From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menumaker: init at 0.99.10
Date: Sat, 29 Sep 2018 03:00:57 +0000
Message-ID: <47507.c425610483@nixpkgs.nixlore.dev>
In-Reply-To: <47507@nixpkgs.nixlore.dev>
References: <47507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47507#issuecomment-425610483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47507&attempt_id=79de8b87-2dee-4577-8d73-a69ef43a5a4d)

Attempted: menumaker

Partial log (click to expand)
```
make[1]: Leaving directory '/build/menumaker-0.99.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10/bin
patching script interpreter paths in /nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10
/nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10/bin/mmaker: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10...
wrapping `/nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10/bin/mmaker'...
/nix/store/4vymbcqvbamsw3983bfzfsaha4lsq8s7-menumaker-0.99.10
```

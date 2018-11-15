From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libmr: init at 0.1.9
Date: Thu, 15 Nov 2018 02:17:15 +0000
Message-ID: <49824.c438891340@nixpkgs.nixlore.dev>
In-Reply-To: <49824@nixpkgs.nixlore.dev>
References: <49824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49824#issuecomment-438891340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49824&attempt_id=d0e231dc-d45b-44a3-95e6-e4e7acd39e7a)

Attempted: pythonPackages.libmr, python3Packages.libmr

Partial log (click to expand)
```
/build/libmr-0.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9
shrinking /nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9/lib/python3.6/site-packages/libmr.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9/lib
patching script interpreter paths in /nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9
checking for references to /build in /nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9...
/nix/store/hkdayhqjafa43nx01rjsvl0s5pvzsbf2-python2.7-libmr-0.1.9
/nix/store/4ggdrk2nic1b5mx63qssfwblkyawm0za-python3.6-libmr-0.1.9
```

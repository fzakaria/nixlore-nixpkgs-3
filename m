From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libmr: init at 0.1.9
Date: Thu, 22 Nov 2018 15:12:48 +0000
Message-ID: <49824.c441058819@nixpkgs.nixlore.dev>
In-Reply-To: <49824@nixpkgs.nixlore.dev>
References: <49824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49824#issuecomment-441058819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49824&attempt_id=cd8ac0d7-6aef-49ff-831f-a28fd02612fe)

Attempted: pythonPackages.libmr, python3Packages.libmr

Partial log (click to expand)
```
/build/libmr-0.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9
shrinking /nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9/lib/python3.7/site-packages/libmr.cpython-37m-aarch64-linux-gnu.so
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9/lib
patching script interpreter paths in /nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9
checking for references to /build in /nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9...
/nix/store/fsf1zqjbzdlvlq1yl9n7hainxlnn703d-python2.7-libmr-0.1.9
/nix/store/562cs2h63hljiprjm69rny9i9zi25m99-python3.7-libmr-0.1.9
```

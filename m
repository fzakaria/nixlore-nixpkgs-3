From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libmr: init at 0.1.9
Date: Thu, 15 Nov 2018 02:17:23 +0000
Message-ID: <49824.c438891366@nixpkgs.nixlore.dev>
In-Reply-To: <49824@nixpkgs.nixlore.dev>
References: <49824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49824#issuecomment-438891366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49824&attempt_id=17b51ed4-9161-429c-8603-571abd7f0269)

Attempted: pythonPackages.libmr, python3Packages.libmr

Partial log (click to expand)
```
/build/libmr-0.1.9
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9
shrinking /nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9/lib/python2.7/site-packages/libmr.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9/lib
patching script interpreter paths in /nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9
checking for references to /build in /nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9...
/nix/store/l46w3nwn2izcc8dfmamhl8g97a3i9hp3-python2.7-libmr-0.1.9
/nix/store/hlfwk0yih78qczzvbg2jpvpmijx3qsh5-python3.6-libmr-0.1.9
```

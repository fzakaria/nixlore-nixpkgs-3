From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: thespian: 3.9.2 -> 3.9.4
Date: Fri, 10 Aug 2018 06:30:21 +0000
Message-ID: <44857.c411988672@nixpkgs.nixlore.dev>
In-Reply-To: <44857@nixpkgs.nixlore.dev>
References: <44857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44857#issuecomment-411988672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44857&attempt_id=184b5ee4-74fe-4b6e-ab5f-a5c14102bc15)

Attempted: pythonPackages.thespian, python3Packages.thespian

Partial log (click to expand)
```
Processing ./thespian-3.9.4-py3-none-any.whl
Installing collected packages: thespian
Successfully installed thespian-3.9.4
/tmp/nix-build-python3.6-thespian-3.9.4.drv-0/thespian-3.9.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znhv2d9mqga6vsndd5fv5b7dfwwl4p6c-python3.6-thespian-3.9.4
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/znhv2d9mqga6vsndd5fv5b7dfwwl4p6c-python3.6-thespian-3.9.4/lib 
patching script interpreter paths in /nix/store/znhv2d9mqga6vsndd5fv5b7dfwwl4p6c-python3.6-thespian-3.9.4
checking for references to /tmp/nix-build-python3.6-thespian-3.9.4.drv-0 in /nix/store/znhv2d9mqga6vsndd5fv5b7dfwwl4p6c-python3.6-thespian-3.9.4...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fuse: 0.2.1 -> 0.3.1 | refactor | python3 support
Date: Sat, 15 Sep 2018 10:52:55 +0000
Message-ID: <46665.c421552061@nixpkgs.nixlore.dev>
In-Reply-To: <46665@nixpkgs.nixlore.dev>
References: <46665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46665#issuecomment-421552061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46665&attempt_id=98960f25-c44a-4b3c-8d95-610317245011)

Attempted: python2.pkgs.fuse, python3.pkgs.fuse

Partial log (click to expand)
```
/build/fuse-python-0.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1
shrinking /nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1/lib/python3.6/site-packages/fuseparts/_fuse.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1/lib
patching script interpreter paths in /nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1
checking for references to /build in /nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1...
/nix/store/f88ng2855g0qxzpbxk6zdljidla4wxkz-python2.7-fuse-python-0.3.1
/nix/store/d2xmzqqlfgx30y1bgii1padgp7y8468s-python3.6-fuse-python-0.3.1
```

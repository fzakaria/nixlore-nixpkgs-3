From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: 5.0.0 -> 5.0.0a
Date: Sat, 17 Mar 2018 07:44:37 +0000
Message-ID: <37227.c373901601@nixpkgs.nixlore.dev>
In-Reply-To: <37227@nixpkgs.nixlore.dev>
References: <37227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37227#issuecomment-373901601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37227&attempt_id=dec65790-0cb0-4486-9db2-227d7ab33d34)

Attempted: most

Partial log (click to expand)
```
/nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 ../lesskeys.rc /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a/share/doc/most
/nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 ../most.rc /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a/share/doc/most
/nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 ../changes.txt /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a/share/doc/most
make[1]: Leaving directory '/private/tmp/nix-build-most-5.0.0a.drv-0/most-5.0.0a/src'
post-installation fixup
gzipping man pages under /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a/bin
patching script interpreter paths in /nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a
/nix/store/20kw7gskv1rvvd20qxs9b4dz2b3bjkp5-most-5.0.0a
```

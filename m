From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.1
Date: Wed, 03 Oct 2018 22:00:53 +0000
Message-ID: <47821.c426818500@nixpkgs.nixlore.dev>
In-Reply-To: <47821@nixpkgs.nixlore.dev>
References: <47821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47821#issuecomment-426818500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47821&attempt_id=edab4fe0-e470-482e-b178-6e1b85988893)

Attempted: dpkg

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1/share/dpkg'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 data/pie-compile.specs data/pie-link.specs data/no-pie-compile.specs data/no-pie-link.specs data/cputable data/ostable data/abitable data/tupletable '/nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1/share/dpkg'
make[2]: Leaving directory '/private/tmp/nix-build-dpkg-1.19.1.drv-0/dpkg-1.19.1'
make[1]: Leaving directory '/private/tmp/nix-build-dpkg-1.19.1.drv-0/dpkg-1.19.1'
post-installation fixup
gzipping man pages under /nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1/lib  /nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1/bin
patching script interpreter paths in /nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1
/nix/store/8hvhpl8gry8xq7afgbdip22qnvkzpazx-dpkg-1.19.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Thu, 29 Nov 2018 21:59:59 +0000
Message-ID: <51047.c443009420@nixpkgs.nixlore.dev>
In-Reply-To: <51047@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#issuecomment-443009420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51047&attempt_id=ceff6a06-58d0-4964-9ff0-38bfb69e9dcb)

Attempted: tychus

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin
shrinking /nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin/bin/tychus
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin/bin
patching script interpreter paths in /nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin
checking for references to /build in /nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
/nix/store/vyr24g7r1xf6dyzp2s5r2gr38190302i-tychus-0.6.3-bin
```

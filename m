From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Thu, 23 Aug 2018 10:00:27 +0000
Message-ID: <45336.c415361498@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-415361498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=119bf312-8287-4150-be11-7ddbb18230a1)

Attempted: Fabric, SDL_image, SDL_mixer, Xaw3d

The following builds were skipped because they don't evaluate on x86_64-darwin: _9pfs, aacskeys, aefs

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
make[1]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/k22gdnva10yxhvfri7cd15zfkvxmq7j9-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/k22gdnva10yxhvfri7cd15zfkvxmq7j9-Xaw3d-1.6.3
/nix/store/zyjxg9rpcm21da9gidlqchn1kjqhycm2-python2.7-Fabric-1.13.2
/nix/store/lx4jsq93xkd0f9mj5fg89nd2rsdbbbi6-SDL_image-1.2.12
/nix/store/a9hnbrrk13jbdl3c4z98z9p62rlck39s-SDL_mixer-1.2.12
/nix/store/k22gdnva10yxhvfri7cd15zfkvxmq7j9-Xaw3d-1.6.3
```

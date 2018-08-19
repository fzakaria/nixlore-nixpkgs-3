From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Sun, 19 Aug 2018 14:35:52 +0000
Message-ID: <45336.c414131909@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-414131909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=a79a1d82-152d-4a5d-afe1-b602aa16a716)

Attempted: Xaw3d

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/mkdir -p '/nix/store/fbx67r16ny7v1d0r32pv83sbzgjqj3mr-Xaw3d-1.6.3/lib/pkgconfig'
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/install -c -m 644 xaw3d.pc '/nix/store/fbx67r16ny7v1d0r32pv83sbzgjqj3mr-Xaw3d-1.6.3/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
make[1]: Leaving directory '/private/tmp/nix-build-Xaw3d-1.6.3.drv-0/libXaw3d-1.6.3'
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbx67r16ny7v1d0r32pv83sbzgjqj3mr-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/fbx67r16ny7v1d0r32pv83sbzgjqj3mr-Xaw3d-1.6.3
/nix/store/fbx67r16ny7v1d0r32pv83sbzgjqj3mr-Xaw3d-1.6.3
```

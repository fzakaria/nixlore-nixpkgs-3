From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xdriinfo: 1.0.5 -> 1.0.6
Date: Wed, 21 Mar 2018 13:25:10 +0000
Message-ID: <37563.c374934941@nixpkgs.nixlore.dev>
In-Reply-To: <37563@nixpkgs.nixlore.dev>
References: <37563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37563#issuecomment-374934941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37563&attempt_id=bf2a9d20-b1db-4bc4-a6b9-b75d8a1d1002)

Attempted: xorg.xdriinfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xdriinfo-1.0.6.drv-0/xdriinfo-1.0.6'
make[1]: Leaving directory '/private/tmp/nix-build-xdriinfo-1.0.6.drv-0/xdriinfo-1.0.6'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/jni8c071q8kfjkawv1gv8jpza7s5wxar-xdriinfo-1.0.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jni8c071q8kfjkawv1gv8jpza7s5wxar-xdriinfo-1.0.6/bin
patching script interpreter paths in /nix/store/jni8c071q8kfjkawv1gv8jpza7s5wxar-xdriinfo-1.0.6
/nix/store/jni8c071q8kfjkawv1gv8jpza7s5wxar-xdriinfo-1.0.6
```

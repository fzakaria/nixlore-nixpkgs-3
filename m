From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xkill: 1.0.4 -> 1.0.5
Date: Wed, 21 Mar 2018 16:19:05 +0000
Message-ID: <37579.c375002532@nixpkgs.nixlore.dev>
In-Reply-To: <37579@nixpkgs.nixlore.dev>
References: <37579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37579#issuecomment-375002532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37579&attempt_id=9f3fa5a9-7016-4261-8a71-ce8c4d543968)

Attempted: xorg.xkill

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-xkill-1.0.5.drv-0/xkill-1.0.5'
make[1]: Leaving directory '/private/tmp/nix-build-xkill-1.0.5.drv-0/xkill-1.0.5'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/yg5qk699b8acf90ji1mj9n2ivagg2k7y-xkill-1.0.5/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg5qk699b8acf90ji1mj9n2ivagg2k7y-xkill-1.0.5/bin
patching script interpreter paths in /nix/store/yg5qk699b8acf90ji1mj9n2ivagg2k7y-xkill-1.0.5
/nix/store/yg5qk699b8acf90ji1mj9n2ivagg2k7y-xkill-1.0.5
```

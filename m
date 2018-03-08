From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.5 -> 0.8.6
Date: Thu, 08 Mar 2018 18:06:12 +0000
Message-ID: <36545.c371572272@nixpkgs.nixlore.dev>
In-Reply-To: <36545@nixpkgs.nixlore.dev>
References: <36545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36545#issuecomment-371572272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36545&attempt_id=c0a33560-da3b-4533-8150-7f881ded19d3)

Partial log (click to expand)
```
Requirement already satisfied: pycparser in /nix/store/hp7gskr9mdla27jwk1776bh3vlz69631-python2.7-pycparser-2.14/lib/python2.7/site-packages (from cffi->pygit2>=0.24.0->gitless==0.8.6)
Installing collected packages: gitless
Successfully installed gitless-0.8.6
/private/tmp/nix-build-gitless-0.8.6.drv-0/source
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlqn6ch8c5y5z6zrj6xr2mqzx2fkfxly-gitless-0.8.6/lib  /nix/store/qlqn6ch8c5y5z6zrj6xr2mqzx2fkfxly-gitless-0.8.6/bin
patching script interpreter paths in /nix/store/qlqn6ch8c5y5z6zrj6xr2mqzx2fkfxly-gitless-0.8.6
wrapping `/nix/store/qlqn6ch8c5y5z6zrj6xr2mqzx2fkfxly-gitless-0.8.6/bin/gl'...
/nix/store/qlqn6ch8c5y5z6zrj6xr2mqzx2fkfxly-gitless-0.8.6
```

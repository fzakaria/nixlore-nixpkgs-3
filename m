From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.61.1 -> 1.1.70.0
Date: Sat, 24 Mar 2018 19:39:58 +0000
Message-ID: <37684.c375919326@nixpkgs.nixlore.dev>
In-Reply-To: <37684@nixpkgs.nixlore.dev>
References: <37684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37684#issuecomment-375919326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37684&attempt_id=6ecf8c90-391c-4707-a776-32722ba05fdc)

Attempted: vulkan-loader

Partial log (click to expand)
```
checking for references to /build in /nix/store/dy9bxwlb2hwjsyfm4cnfqdz1sdq8gyfn-vulkan-loader-1.1.70.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos
shrinking /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos/bin/.cubepp-wrapped
shrinking /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos/bin/.cube-wrapped
shrinking /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos/bin/smoketest
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos/bin
patching script interpreter paths in /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos
checking for references to /build in /nix/store/zfkdhy8ilr6jvrq1vq6676lqrd8zs2cl-vulkan-loader-1.1.70.0-demos...
/nix/store/j0149rsq9h97f9s4w68b2mpj3nwl5jji-vulkan-loader-1.1.70.0
```

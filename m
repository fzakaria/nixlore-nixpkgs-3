From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 15:52:50 +0000
Message-ID: <40276.c388096640@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-388096640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=f3c9c710-c6e7-400e-b463-5f1aae9b9066)

Attempted: cscope, fossil, yacas

Partial log (click to expand)
```
-- Installing: /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/share/yacas/tests/transforms.yts
-- Installing: /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/share/yacas/tests/test-yacas
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1
shrinking /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/bin/yacas
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/lib  /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/bin
patching script interpreter paths in /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1
/nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1/share/yacas/tests/test-yacas: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dmcv2fiifmpkfsyy5bv26jl9xaay4vic-yacas-1.6.1...
```

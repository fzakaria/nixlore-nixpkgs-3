From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: init at 2017-10-11
Date: Thu, 17 May 2018 19:51:37 +0000
Message-ID: <40685.c389988293@nixpkgs.nixlore.dev>
In-Reply-To: <40685@nixpkgs.nixlore.dev>
References: <40685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40685#issuecomment-389988293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40685&attempt_id=3d1e7c3a-90c3-4dea-a24f-2028ff630d34)

Attempted: bashplotlib

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11/lib  /nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11/bin
patching script interpreter paths in /nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11
checking for references to /build in /nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11...
wrapping `/nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11/bin/scatter'...
wrapping `/nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11/bin/hist'...
/nix/store/ri56qpi5xgcdbdl47cxclfwm9l2y001r-bashplotlib-2017-10-11-2017-10-11
```

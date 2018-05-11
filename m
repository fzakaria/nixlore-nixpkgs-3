From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: port to qt5
Date: Fri, 11 May 2018 16:55:15 +0000
Message-ID: <40371.c388422096@nixpkgs.nixlore.dev>
In-Reply-To: <40371@nixpkgs.nixlore.dev>
References: <40371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40371#issuecomment-388422096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40371&attempt_id=9137709d-3ba3-4a86-9389-5a69392448a9)

Attempted: git-cola

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/lib  /nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/bin
patching script interpreter paths in /nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1
/nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/share/git-cola/bin/ssh-askpass-darwin: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/share/git-cola/bin/git-xbase: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/share/git-cola/bin/ssh-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1...
wrapping `/nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/bin/git-cola'...
wrapping `/nix/store/mhi1jl84wbvymy2dxgcf1h4y2qafm07h-git-cola-3.1/bin/git-dag'...
postPatchMkspecs
```

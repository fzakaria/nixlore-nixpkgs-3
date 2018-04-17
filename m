From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 04:09:27 +0000
Message-ID: <39027.c381832117@nixpkgs.nixlore.dev>
In-Reply-To: <39027@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#issuecomment-381832117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39027&attempt_id=3eaa441e-c0d6-4511-a4d3-921b8fad3c9d)

Attempted: grass

Partial log (click to expand)
```
shrinking /nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1/bin/las2txt
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1/lib  /nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1/bin
patching script interpreter paths in /nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1
/nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1/bin/liblas-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/713351q0k44xgcgbp5paxalwmy2a3261-libLAS-1.8.1...
/nix/store/3y0wxpkxzs6yz73iw35d17qr1wp4p2i4-stdenv-linux/setup: line 99: install_name_tool: command not found
builder for '/nix/store/00zhy0ddyavzsjvgz8ibfab3zq6h526f-libLAS-1.8.1.drv' failed with exit code 127
cannot build derivation '/nix/store/7af8l97f0mwyg4y55bzcfhlbfvzcn7xd-grass-7.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7af8l97f0mwyg4y55bzcfhlbfvzcn7xd-grass-7.2.2.drv' failed
```

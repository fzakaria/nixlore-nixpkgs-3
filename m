From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 1.4.8 -> 2.0.0
Date: Tue, 17 Apr 2018 02:34:30 +0000
Message-ID: <39024.c381812354@nixpkgs.nixlore.dev>
In-Reply-To: <39024@nixpkgs.nixlore.dev>
References: <39024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39024#issuecomment-381812354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39024&attempt_id=0f88c04c-c142-4933-b748-1cf3ada88da6)

Attempted: hyper

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mjaif3gdx6mxsvakschl9p4ngycbpczf-hyper-2.0.0/bin
patching script interpreter paths in /nix/store/mjaif3gdx6mxsvakschl9p4ngycbpczf-hyper-2.0.0
head: error writing 'standard output': Broken pipe
/nix/store/mjaif3gdx6mxsvakschl9p4ngycbpczf-hyper-2.0.0/opt/Hyper/resources/bin/hyper: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/mjaif3gdx6mxsvakschl9p4ngycbpczf-hyper-2.0.0...
/nix/store/mjaif3gdx6mxsvakschl9p4ngycbpczf-hyper-2.0.0
```

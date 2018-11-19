From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.4 -> 1.6.5
Date: Mon, 19 Nov 2018 12:25:45 +0000
Message-ID: <50714.c439876170@nixpkgs.nixlore.dev>
In-Reply-To: <50714@nixpkgs.nixlore.dev>
References: <50714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50714#issuecomment-439876170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50714&attempt_id=e2c4ed79-0d89-4a59-a2f3-2db425c5969f)

Attempted: kubetail

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmadhavm2y0v0mb5p3l42rlh23g4l42m-kubetail-1.6.5/bin
patching script interpreter paths in /nix/store/fmadhavm2y0v0mb5p3l42rlh23g4l42m-kubetail-1.6.5
/nix/store/fmadhavm2y0v0mb5p3l42rlh23g4l42m-kubetail-1.6.5/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/fmadhavm2y0v0mb5p3l42rlh23g4l42m-kubetail-1.6.5
```

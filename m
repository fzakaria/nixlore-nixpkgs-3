From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: 0.3 -> 0.4
Date: Wed, 28 Feb 2018 05:06:35 +0000
Message-ID: <36085.c369123019@nixpkgs.nixlore.dev>
In-Reply-To: <36085@nixpkgs.nixlore.dev>
References: <36085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36085#issuecomment-369123019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36085&attempt_id=8f2ded6a-727a-4e3d-b070-fa7ca5db2b98)

Partial log (click to expand)
```
shrinking /nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/bin/vis-menu
gzipping man pages under /nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/bin 
patching script interpreter paths in /nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4
/nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/bin/vis-clipboard: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/bin/vis-open: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4/bin/vis-complete: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-vis-0.4.drv-0 in /nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4...
/nix/store/zr63rvkc5wimxwiwglp97yvdg71yj1jx-vis-0.4
```

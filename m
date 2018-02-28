From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] povray: 3.7.0.4 -> 3.7.0.7
Date: Wed, 28 Feb 2018 03:36:31 +0000
Message-ID: <35973.c369110779@nixpkgs.nixlore.dev>
In-Reply-To: <35973@nixpkgs.nixlore.dev>
References: <35973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35973#issuecomment-369110779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35973&attempt_id=21e5dc21-bffc-4e2c-b71c-9b3a7a230eef)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/bin 
patching script interpreter paths in /nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/share/povray-3.7/scripts/portfolio.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/share/povray-3.7/scripts/allanim.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/share/povray-3.7/scripts/render_anim.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/share/povray-3.7/scripts/render_scene.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7/share/povray-3.7/scripts/allscene.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-povray-3.7.0.7.drv-0 in /nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7...
/nix/store/rk5yid5v5bb50v4pxzfwdl72939m1djr-povray-3.7.0.7
```

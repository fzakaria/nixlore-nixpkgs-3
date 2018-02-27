From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librep: 0.92.6 -> 0.92.7
Date: Tue, 27 Feb 2018 06:06:08 +0000
Message-ID: <35804.c368758121@nixpkgs.nixlore.dev>
In-Reply-To: <35804@nixpkgs.nixlore.dev>
References: <35804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35804#issuecomment-368758121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35804&attempt_id=5d2bed27-16d2-468e-96ad-190f0a34c37d)

Partial log (click to expand)
```
shrinking /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/lib/rep/rep/data/tables.so
shrinking /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/lib/librep.so.16.0.0
gzipping man pages under /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/lib  /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/bin 
patching script interpreter paths in /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7
/nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/lib/rep/emulate-gnu-tar: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7/lib/rep/install-aliases: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-librep-0.92.7.drv-0 in /nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7...
/nix/store/n46m9li9xl794686xii90gh0hqgh2v7d-librep-0.92.7
```

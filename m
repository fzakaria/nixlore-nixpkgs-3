From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.3 -> 2.5
Date: Tue, 27 Feb 2018 13:23:27 +0000
Message-ID: <35708.c368871485@nixpkgs.nixlore.dev>
In-Reply-To: <35708@nixpkgs.nixlore.dev>
References: <35708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35708#issuecomment-368871485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35708&attempt_id=2e6a6660-6bb0-4c3f-8a5b-1d2679af30d0)

Partial log (click to expand)
```
gzipping man pages under /nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28/bin 
patching script interpreter paths in /nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28
/nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28/bin/.repotool-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28/bin/.reposurgeon-wrapped: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28/bin/.repodiffer-wrapped: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
checking for references to /tmp/nix-build-reposurgeon-3.28.drv-0 in /nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28...
/nix/store/3q6rdwkc830nx8k6ni8gjkggx4yr3cp5-reposurgeon-3.28
/nix/store/14r53ilafr0lhqc5czfifp4bwqk5rh1c-fossil-2.5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thttpd: 2.27 -> 2.28
Date: Wed, 28 Feb 2018 04:44:48 +0000
Message-ID: <36057.c369120155@nixpkgs.nixlore.dev>
In-Reply-To: <36057@nixpkgs.nixlore.dev>
References: <36057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36057#issuecomment-369120155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36057&attempt_id=87a5e98c-02db-4675-8d13-fc1810a8b304)

Partial log (click to expand)
```
shrinking /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/sbin/makeweb
shrinking /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/sbin/htpasswd
gzipping man pages under /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/sbin 
patching script interpreter paths in /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28
/nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/sbin/syslogtocern: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-thttpd-2.28.drv-0 in /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28...
moving /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/sbin/* to /nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28/bin
/nix/store/y5ysgh6ivjgwngq37kgzlamkh91mp0qk-thttpd-2.28
```

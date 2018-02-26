From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diod: 1.0.23 -> 1.0.24
Date: Mon, 26 Feb 2018 06:02:11 +0000
Message-ID: <35619.c368399198@nixpkgs.nixlore.dev>
In-Reply-To: <35619@nixpkgs.nixlore.dev>
References: <35619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35619#issuecomment-368399198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35619&attempt_id=589f38fb-0ccf-416b-8bd9-44bb7955f28a)

Partial log (click to expand)
```
shrinking /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/sbin/diodload
shrinking /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/sbin/diodcat
shrinking /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/sbin/diodls
gzipping man pages under /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/sbin 
patching script interpreter paths in /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24
/nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/etc/auto.diod: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-diod-1.0.24.drv-0 in /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24...
moving /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/sbin/* to /nix/store/6cg1sba0szxb33hhk28qxbsw5hdlsrkd-diod-1.0.24/bin
```

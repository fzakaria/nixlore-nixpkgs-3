From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.7 -> 3.0.8
Date: Tue, 27 Feb 2018 03:36:10 +0000
Message-ID: <35715.c368736485@nixpkgs.nixlore.dev>
In-Reply-To: <35715@nixpkgs.nixlore.dev>
References: <35715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35715#issuecomment-368736485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35715&attempt_id=cb07bb1a-5dbd-4162-9e32-331f707e3b07)

Partial log (click to expand)
```
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/checksel: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/ipmiutil.setup: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/ipmi.init.basic: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-ipmiutil-3.0.8.drv-0 in /nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8...
moving /nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/sbin/* to /nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/bin
moving /nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/lib64/* to /nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8/lib
/nix/store/baln3glisdn669gcqrpnbxin1i54wym8-ipmiutil-3.0.8
```

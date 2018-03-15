From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] policycoreutils: build with gcc6
Date: Thu, 15 Mar 2018 21:52:52 +0000
Message-ID: <37148.c373534780@nixpkgs.nixlore.dev>
In-Reply-To: <37148@nixpkgs.nixlore.dev>
References: <37148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37148#issuecomment-373534780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37148&attempt_id=8b8ff525-50ba-46b3-a4c2-c8cefe426c08)

Attempted: policycoreutils

Partial log (click to expand)
```
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin/sepolgen-ifgen: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin/audit2allow: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin/chcat: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin/sandbox: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin/sepolicy: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/lib/python2.7/site-packages/seobject.py: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/sbin/semanage: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -Es"
/nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/sbin/fixfiles: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-policycoreutils-2.4.drv-0 in /nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4...
moving /nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/sbin/* to /nix/store/s86xgwqvpb9a1qn51hzadw4g18qhci2w-policycoreutils-2.4/bin
```

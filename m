From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Thu, 22 Feb 2018 14:07:37 +0000
Message-ID: <35151.c367691147@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-367691147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=5fe67652-e7b5-457c-a705-ce12f967e1a0)

Partial log (click to expand)
```
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/bin/.virt-install-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/bin/.virt-clone-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/bin/.virt-convert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/bin/.virt-xml-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/share/virt-manager/virt-install: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/share/virt-manager/virt-manager: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/share/virt-manager/virt-clone: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/share/virt-manager/virt-convert: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
/nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0/share/virt-manager/virt-xml: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python2"
checking for references to /tmp/nix-build-virt-manager-1.5.0.drv-0 in /nix/store/4clwsjyapkbv7z2bhfr9jv5hwywwabsq-virt-manager-1.5.0...
```

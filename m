From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks: point to udisks2
Date: Wed, 28 Feb 2018 15:24:18 +0000
Message-ID: <35492.c369273830@nixpkgs.nixlore.dev>
In-Reply-To: <35492@nixpkgs.nixlore.dev>
References: <35492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35492#issuecomment-369273830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35492&attempt_id=0f795da2-ca66-478d-95be-0d5d8c46cf7a)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5/bin 
patching script interpreter paths in /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5
/nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5/bin/spacefm-installer: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-spacefm-1.0.5.drv-0 in /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5...
Wrapping program /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5/bin/spacefm-auth
Wrapping program /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5/bin/spacefm
Wrapping program /nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5/bin/spacefm-installer
/nix/store/qj378rp20hgdpnpagmz241zdyszl70b3-spacefm-1.0.5
/nix/store/csbq1w52ggwkg1gqk1zkb2d9a7i29h4w-udisks-2.1.6
/nix/store/p2zkhlhhfnxvn66jns9aya2vsyczni67-udisks-glue-1.3.5
```

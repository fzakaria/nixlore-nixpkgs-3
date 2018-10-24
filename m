From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.MechanicalSoup: 0.10.0 -> 0.11.0
Date: Wed, 24 Oct 2018 12:08:22 +0000
Message-ID: <48999.c432629112@nixpkgs.nixlore.dev>
In-Reply-To: <48999@nixpkgs.nixlore.dev>
References: <48999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48999#issuecomment-432629112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48999&attempt_id=5c3e1f93-0b3e-47a8-8a7e-1b2db5293f5d)

Attempted: python36Packages.MechanicalSoup

Partial log (click to expand)
```
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9j3gfa7by9id4s06hn66s3vrw0jih1yj-python3.6-certifi-2018.8.24/lib/python3.6/site-packages (from requests>=2.0->MechanicalSoup==0.11.0) (2018.8.24)
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests>=2.0->MechanicalSoup==0.11.0) (1.23)
Installing collected packages: MechanicalSoup
Successfully installed MechanicalSoup-0.11.0
/private/tmp/nix-build-python3.6-MechanicalSoup-0.11.0.drv-0/MechanicalSoup-0.11.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lhgwhdvgildyc46n04baqanljrhfh6kj-python3.6-MechanicalSoup-0.11.0/lib
patching script interpreter paths in /nix/store/lhgwhdvgildyc46n04baqanljrhfh6kj-python3.6-MechanicalSoup-0.11.0
/nix/store/lhgwhdvgildyc46n04baqanljrhfh6kj-python3.6-MechanicalSoup-0.11.0
```

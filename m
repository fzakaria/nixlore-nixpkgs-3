From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.influxdb: 4.0.0 -> 5.2.0
Date: Wed, 24 Oct 2018 16:27:54 +0000
Message-ID: <49042.c432729520@nixpkgs.nixlore.dev>
In-Reply-To: <49042@nixpkgs.nixlore.dev>
References: <49042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49042#issuecomment-432729520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49042&attempt_id=1422051e-f59b-4da6-9b4f-287850c330d0)

Attempted: python36Packages.influxdb

Partial log (click to expand)
```
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9j3gfa7by9id4s06hn66s3vrw0jih1yj-python3.6-certifi-2018.8.24/lib/python3.6/site-packages (from requests>=2.17.0->influxdb==5.2.0) (2018.8.24)
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests>=2.17.0->influxdb==5.2.0) (1.23)
Installing collected packages: influxdb
Successfully installed influxdb-5.2.0
/private/tmp/nix-build-python3.6-influxdb-5.2.0.drv-0/influxdb-5.2.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkrdr8qr762yxn5s4sl366z29nbdb4jl-python3.6-influxdb-5.2.0/lib
patching script interpreter paths in /nix/store/vkrdr8qr762yxn5s4sl366z29nbdb4jl-python3.6-influxdb-5.2.0
/nix/store/vkrdr8qr762yxn5s4sl366z29nbdb4jl-python3.6-influxdb-5.2.0
```

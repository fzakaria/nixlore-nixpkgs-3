From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.requests_download: 0.1.1 -> 0.1.2
Date: Wed, 24 Oct 2018 06:52:09 +0000
Message-ID: <48961.c432534593@nixpkgs.nixlore.dev>
In-Reply-To: <48961@nixpkgs.nixlore.dev>
References: <48961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48961#issuecomment-432534593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48961&attempt_id=5c172105-8019-4c2d-a181-d3d1b79007df)

Attempted: python36Packages.requests_download

Partial log (click to expand)
```
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9j3gfa7by9id4s06hn66s3vrw0jih1yj-python3.6-certifi-2018.8.24/lib/python3.6/site-packages (from requests->requests-download==0.1.2) (2018.8.24)
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests->requests-download==0.1.2) (1.23)
Installing collected packages: requests-download
Successfully installed requests-download-0.1.2
/private/tmp/nix-build-python3.6-requests_download-0.1.2.drv-0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/byvpw3gl6ym5rb856v4izj3wsn2l3065-python3.6-requests_download-0.1.2/lib
patching script interpreter paths in /nix/store/byvpw3gl6ym5rb856v4izj3wsn2l3065-python3.6-requests_download-0.1.2
/nix/store/byvpw3gl6ym5rb856v4izj3wsn2l3065-python3.6-requests_download-0.1.2
```

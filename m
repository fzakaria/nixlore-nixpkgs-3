From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.splinter: 0.8.0 -> 0.9.0
Date: Fri, 09 Nov 2018 01:47:36 +0000
Message-ID: <49969.c437221391@nixpkgs.nixlore.dev>
In-Reply-To: <49969@nixpkgs.nixlore.dev>
References: <49969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49969#issuecomment-437221391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49969&attempt_id=56676643-028d-487e-9a52-b7c0b3f45dbd)

Attempted: python36Packages.splinter

Partial log (click to expand)
```
Requirement already satisfied: selenium>=3.14.0 in /nix/store/pp712093qzhms8rz2fbim1r1fix4qynp-python3.6-selenium-3.14.1/lib/python3.6/site-packages (from splinter==0.9.0) (3.14.1)
Requirement already satisfied: urllib3 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from selenium>=3.14.0->splinter==0.9.0) (1.23)
Installing collected packages: splinter
Successfully installed splinter-0.9.0
/private/tmp/nix-build-python3.6-splinter-0.9.0.drv-0/splinter-0.9.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p16j6prnz4brs441rmksj9s04anz2dix-python3.6-splinter-0.9.0/lib
patching script interpreter paths in /nix/store/p16j6prnz4brs441rmksj9s04anz2dix-python3.6-splinter-0.9.0
/nix/store/p16j6prnz4brs441rmksj9s04anz2dix-python3.6-splinter-0.9.0
```

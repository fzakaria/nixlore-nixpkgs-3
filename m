From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.aiohttp: 3.3.2 -> 3.4.4
Date: Wed, 24 Oct 2018 15:49:00 +0000
Message-ID: <49024.c432714243@nixpkgs.nixlore.dev>
In-Reply-To: <49024@nixpkgs.nixlore.dev>
References: <49024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49024#issuecomment-432714243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49024&attempt_id=b1748aee-094f-4737-bf39-b6bbcc865f8d)

Attempted: python36Packages.aiohttp

Partial log (click to expand)
```
Requirement already satisfied: multidict<5.0,>=4.0 in /nix/store/311ywlyncsyanaphxkxzmak0rnm805c1-python3.6-multidict-4.3.1/lib/python3.6/site-packages (from aiohttp==3.4.4) (4.3.1)
Requirement already satisfied: idna>=2.0 in /nix/store/4jjf0p6pcclxnlm611hyyp93idmm7cnb-python3.6-idna-2.7/lib/python3.6/site-packages (from yarl<2.0,>=1.0->aiohttp==3.4.4) (2.7)
Installing collected packages: aiohttp
Successfully installed aiohttp-3.4.4
/private/tmp/nix-build-python3.6-aiohttp-3.4.4.drv-0/aiohttp-3.4.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/41y0d4q61jj13609hisc1askighfcnbs-python3.6-aiohttp-3.4.4/lib
patching script interpreter paths in /nix/store/41y0d4q61jj13609hisc1askighfcnbs-python3.6-aiohttp-3.4.4
/nix/store/41y0d4q61jj13609hisc1askighfcnbs-python3.6-aiohttp-3.4.4
```

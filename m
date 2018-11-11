From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:37:40 +0000
Message-ID: <49676.c437641110@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437641110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=66570cd6-3a46-47ef-99c6-0744e48cc194)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Requirement already satisfied: six>=1.10.0 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from gin-config==0.1.1.2) (1.11.0)
Installing collected packages: gin-config
Successfully installed gin-config-0.1.1.2
/private/tmp/nix-build-python3.6-gin-config-0.1.1.2.drv-0/gin-config-0.1.1.2
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhb03739jy72lckb29gpnpxiv354hwfc-python3.6-gin-config-0.1.1.2/lib
patching script interpreter paths in /nix/store/dhb03739jy72lckb29gpnpxiv354hwfc-python3.6-gin-config-0.1.1.2
/nix/store/kwfyaxy00pc1ndqjavxzbbvsmz95c3qm-python2.7-gin-config-0.1.1.2
/nix/store/dhb03739jy72lckb29gpnpxiv354hwfc-python3.6-gin-config-0.1.1.2
```

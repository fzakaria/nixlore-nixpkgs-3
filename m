From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stevedore: 1.29.0 -> 1.30.0
Date: Fri, 09 Nov 2018 01:26:33 +0000
Message-ID: <49967.c437217365@nixpkgs.nixlore.dev>
In-Reply-To: <49967@nixpkgs.nixlore.dev>
References: <49967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49967#issuecomment-437217365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49967&attempt_id=4786bc4d-68a4-4dc1-bad4-43004ff6847c)

Attempted: python36Packages.stevedore

Partial log (click to expand)
```
Requirement already satisfied: six>=1.10.0 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from stevedore==1.30.0) (1.11.0)
Requirement already satisfied: pbr!=2.1.0,>=2.0.0 in /nix/store/z4hsfprr4dy99wb49zs6lalbifldrcxd-python3.6-pbr-4.2.0/lib/python3.6/site-packages (from stevedore==1.30.0) (4.2.0)
Installing collected packages: stevedore
Successfully installed stevedore-1.30.0
/private/tmp/nix-build-python3.6-stevedore-1.30.0.drv-0/stevedore-1.30.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p98a2ixwsm5wmqzai26qdj8w8c200xnb-python3.6-stevedore-1.30.0/lib
patching script interpreter paths in /nix/store/p98a2ixwsm5wmqzai26qdj8w8c200xnb-python3.6-stevedore-1.30.0
/nix/store/p98a2ixwsm5wmqzai26qdj8w8c200xnb-python3.6-stevedore-1.30.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.kazoo: 2.2.1 -> 2.5.0
Date: Wed, 24 Oct 2018 08:07:23 +0000
Message-ID: <48970.c432555423@nixpkgs.nixlore.dev>
In-Reply-To: <48970@nixpkgs.nixlore.dev>
References: <48970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48970#issuecomment-432555423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48970&attempt_id=197faf56-f4f0-4cc7-b4a9-d1a21a424888)

Attempted: python36Packages.kazoo

Partial log (click to expand)
```
Processing ./kazoo-2.5.0-py2.py3-none-any.whl
Requirement already satisfied: six in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from kazoo==2.5.0) (1.11.0)
Installing collected packages: kazoo
Successfully installed kazoo-2.5.0
/private/tmp/nix-build-python3.6-kazoo-2.5.0.drv-0/kazoo-2.5.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjll5z2s8cx9xmkzfgimbzb5dails22w-python3.6-kazoo-2.5.0/lib
patching script interpreter paths in /nix/store/wjll5z2s8cx9xmkzfgimbzb5dails22w-python3.6-kazoo-2.5.0
/nix/store/wjll5z2s8cx9xmkzfgimbzb5dails22w-python3.6-kazoo-2.5.0
```

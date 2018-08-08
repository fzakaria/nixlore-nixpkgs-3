From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.10 -> 4.0.11
Date: Wed, 08 Aug 2018 08:20:28 +0000
Message-ID: <44684.c411326787@nixpkgs.nixlore.dev>
In-Reply-To: <44684@nixpkgs.nixlore.dev>
References: <44684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44684#issuecomment-411326787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44684&attempt_id=a346eae5-79fb-4f3e-8a2f-1a5406970cff)

Attempted: redis

Partial log (click to expand)
```
    INSTALL install
    INSTALL install
    INSTALL install
    INSTALL install
make[1]: Leaving directory '/private/tmp/nix-build-redis-4.0.11.drv-0/redis-4.0.11/src'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymflhkqp9h1g2ks05f6abckd3k0pci1w-redis-4.0.11/bin
patching script interpreter paths in /nix/store/ymflhkqp9h1g2ks05f6abckd3k0pci1w-redis-4.0.11
/nix/store/ymflhkqp9h1g2ks05f6abckd3k0pci1w-redis-4.0.11
```

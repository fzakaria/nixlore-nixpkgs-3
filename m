From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 05 May 2018 10:19:19 +0000
Message-ID: <39295.c386795284@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-386795284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39295&attempt_id=1b9f37d8-7c19-41e2-b84a-de355a3d8a9b)

The following builds were skipped because they don't evaluate on x86_64-linux: nano-wallet

Partial log (click to expand)
```
Cannot nix-instantiate `nano-wallet' because:
error: while evaluating 'callPackageWith' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/lib/customisation.nix:113:35, called from /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/pkgs/top-level/all-packages.nix:4581:17:
while evaluating 'makeOverridable' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/lib/customisation.nix:72:24, called from /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/lib/customisation.nix:117:8:
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/pkgs/applications/altcoins/nano-wallet/default.nix:1:1 called without required argument 'mesa', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/e81c0f05.packethost.net/lib/customisation.nix:74:12

```

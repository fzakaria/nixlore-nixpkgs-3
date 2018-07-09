From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] Remove binary blobs
Date: Mon, 09 Jul 2018 19:35:08 +0000
Message-ID: <43263.c403595073@nixpkgs.nixlore.dev>
In-Reply-To: <43263@nixpkgs.nixlore.dev>
References: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263#issuecomment-403595073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43263&attempt_id=c2bfd08e-84a1-44a1-b4d2-fd694b7d8c79)

The following builds were skipped because they don't evaluate on x86_64-darwin: dropbox

Partial log (click to expand)
```
Cannot nix-instantiate `dropbox' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:113:35, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/top-level/all-packages.nix[0m:18127:13:
while evaluating 'makeOverridable' at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:72:24, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:117:8:
while evaluating anonymous function at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/applications/networking/dropbox/default.nix[0m:1:1, called from [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/lib/customisation.nix[0m:74:12:
assertion failed at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/applications/networking/dropbox/default.nix[0m:5:1

```

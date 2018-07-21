From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: 4.1.1p1 -> 4.1.1p2
Date: Sat, 21 Jul 2018 04:57:47 +0000
Message-ID: <43853.c406770843@nixpkgs.nixlore.dev>
In-Reply-To: <43853@nixpkgs.nixlore.dev>
References: <43853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43853#issuecomment-406770843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43853&attempt_id=cd914dc4-4f4b-4996-baea-020d8149a2b8)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsi686Linux.singular

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsi686Linux.singular' because:
[31;1merror:[0m assertion failed at [1m/private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/top-level/stage.nix[0m:153:21

```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: 0.8.4 -> 0.9.6
Date: Wed, 28 Feb 2018 18:14:36 +0000
Message-ID: <36096.c369331237@nixpkgs.nixlore.dev>
In-Reply-To: <36096@nixpkgs.nixlore.dev>
References: <36096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36096#issuecomment-369331237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36096&attempt_id=d72de3dc-46be-448b-98ad-69db2bcb0d17)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'src' of the derivation 'xidel-0.9.6' at [1m/var/lib/gc-of-borg/nix-test-rs-32/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-32/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
xidel is not supported on aarch64-linux
```

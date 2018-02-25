From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.4.2 -> 1.5.1
Date: Sun, 25 Feb 2018 16:12:21 +0000
Message-ID: <35550.c368321646@nixpkgs.nixlore.dev>
In-Reply-To: <35550@nixpkgs.nixlore.dev>
References: <35550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35550#issuecomment-368321646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35550&attempt_id=8597dedb-44ef-4dc2-bb15-c1d54f7e7ffc)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'buildFlags' of the derivation 'bandwidth-1.5.1' at [1m/var/lib/gc-of-borg/nix-test-rs-1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-1/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
Unknown architecture
```

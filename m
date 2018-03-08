From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-release: 0.6.2 -> 0.7.2
Date: Thu, 08 Mar 2018 17:49:19 +0000
Message-ID: <36543.c371567053@nixpkgs.nixlore.dev>
In-Reply-To: <36543@nixpkgs.nixlore.dev>
References: <36543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36543#issuecomment-371567053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36543&attempt_id=6b3f238f-723f-4061-b5c8-c7a5cd9d37dd)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating the attribute 'installPhase' of the derivation 'github-release-0.7.2' at [1m/var/lib/gc-of-borg/nix-test-rs-30/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-30/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
assertion failed at [1m/var/lib/gc-of-borg/nix-test-rs-30/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-30/pkgs/development/tools/github/github-release/default.nix[0m:7:14
```

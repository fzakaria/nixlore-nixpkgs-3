From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv.buildTools: 26.0.1 -> 26.0.2
Date: Tue, 20 Mar 2018 22:33:45 +0000
Message-ID: <36911.c374780179@nixpkgs.nixlore.dev>
In-Reply-To: <36911@nixpkgs.nixlore.dev>
References: <36911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36911#issuecomment-374780179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36911&attempt_id=33e2e9f5-000a-4842-b37d-7f006f8e530c)

The following builds were skipped because they don't evaluate on aarch64-linux: androidenv.buildTools

Partial log (click to expand)
```
Cannot nix-instantiate `androidenv.buildTools' because:
[31;1merror:[0m while evaluating the attribute 'src' of the derivation 'android-build-tools-r26.0.2' at [1m/var/lib/gc-of-borg/nix-test-rs-22/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-22/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
System aarch64-linux not supported!

```

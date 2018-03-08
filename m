From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Thu, 08 Mar 2018 22:41:01 +0000
Message-ID: <35557.c371650087@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-371650087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=b84a20aa-f781-47f2-8d98-ca461dc5b826)

Partial log (click to expand)
```
[31;1merror:[0m while evaluating anonymous function at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:4:1, called from [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/make-derivation.nix[0m:206:18:
while evaluating 'checkValidity' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:184:19, called from [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:199:15:
while evaluating 'hasDeniedUnfreeLicense' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:59:28, called from [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:185:8:
while evaluating 'isUnfree' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:44:14, called from [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:62:5:
while evaluating 'toList' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/lib/lists.nix[0m:221:12, called from [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/stdenv/generic/check-meta.nix[0m:62:15:
while evaluating the attribute 'meta.license' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/applications/networking/flexget/default.nix[0m:64:5:
undefined variable 'stdenv' at [1m/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/applications/networking/flexget/default.nix[0m:61:15
```

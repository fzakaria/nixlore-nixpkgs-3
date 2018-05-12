From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 19:37:14 +0000
Message-ID: <40407.c388577944@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388577944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40407&attempt_id=84904d92-22ce-4666-8a8c-93b8887dab66)

The following builds were skipped because they don't evaluate on aarch64-linux: xorg.xorgserver

Partial log (click to expand)
```
Cannot nix-instantiate `xorg.xorgserver' because:
[31;1merror:[0m while evaluating the attribute 'postInstall' of the derivation 'xorg-server-1.19.6' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/stdenv/generic/make-derivation.nix[0m:148:11:
attribute 'mesa' missing, at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/servers/x11/xorg/overrides.nix[0m:514:42

```

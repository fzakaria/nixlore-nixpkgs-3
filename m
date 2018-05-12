From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 19:37:20 +0000
Message-ID: <40407.c388577951@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388577951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40407&attempt_id=7aecc67f-51a7-4e40-aca9-e331702e0aab)

The following builds were skipped because they don't evaluate on x86_64-linux: xorg.xorgserver

Partial log (click to expand)
```
Cannot nix-instantiate `xorg.xorgserver' because:
error: while evaluating the attribute 'postInstall' of the derivation 'xorg-server-1.19.6' at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/stdenv/generic/make-derivation.nix:148:11:
attribute 'mesa' missing, at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/pkgs/servers/x11/xorg/overrides.nix:514:42

```

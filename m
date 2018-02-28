From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.8.5 -> 0.8.6
Date: Wed, 28 Feb 2018 04:39:21 +0000
Message-ID: <36042.c369119424@nixpkgs.nixlore.dev>
In-Reply-To: <36042@nixpkgs.nixlore.dev>
References: <36042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36042#issuecomment-369119424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36042&attempt_id=cfb1d0c8-b143-4a54-ab77-a4c159fa12b0)

Partial log (click to expand)
```
shrinking /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6/lib/lv2/synthv1.lv2/synthv1_ui.so
shrinking /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6/lib/libsynthv1_ui.so.0.8.6
gzipping man pages under /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6/lib  /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6/bin 
patching script interpreter paths in /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6
checking for references to /tmp/nix-build-synthv1-0.8.6.drv-0 in /nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/7pwn9i2vv8ivh54njqb2l2xs8rkkk3x3-synthv1-0.8.6
```

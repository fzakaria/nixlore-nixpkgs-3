From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.7.8 -> 1.8.1
Date: Wed, 28 Feb 2018 03:33:05 +0000
Message-ID: <35970.c369110271@nixpkgs.nixlore.dev>
In-Reply-To: <35970@nixpkgs.nixlore.dev>
References: <35970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35970#issuecomment-369110271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35970&attempt_id=aabb35cd-00bb-46d3-802e-4b2d3c071665)

Partial log (click to expand)
```
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoUtil.so.51
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoNetSSL.so.51
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoMongoDB.so.51
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoDataODBC.so.51
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoFoundation.so.51
shrinking /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib/libPocoRedis.so.51
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/lib  /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1/bin 
patching script interpreter paths in /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1
checking for references to /tmp/nix-build-poco-1.8.1.drv-0 in /nix/store/i0mvrxm8vlgilmmkqrlp33g122iw5zlm-poco-1.8.1...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: Add darwin support
Date: Thu, 09 Aug 2018 19:33:53 +0000
Message-ID: <44829.c411871499@nixpkgs.nixlore.dev>
In-Reply-To: <44829@nixpkgs.nixlore.dev>
References: <44829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44829#issuecomment-411871499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44829&attempt_id=7b8e81e8-f0b5-431c-ab24-11372bb1f6c8)

Attempted: palp

Partial log (click to expand)
```
shrinking /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin/mori-6d.x
shrinking /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin/nef-6d.x
shrinking /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin/poly-6d.x
shrinking /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin/cws-6d.x
shrinking /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin/class-6d.x
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1/bin 
patching script interpreter paths in /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1
checking for references to /tmp/nix-build-palp-6d-2.1.drv-0 in /nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1...
/nix/store/ridl42nwzkj5bcfln4ii8m1ybkxa2kjb-palp-6d-2.1
```

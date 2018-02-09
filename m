From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init libdmg-hfsplus, use instead of xpwn to fix Linux xcode extraction
Date: Fri, 09 Feb 2018 12:48:00 +0000
Message-ID: <34503.c364424809@nixpkgs.nixlore.dev>
In-Reply-To: <34503@nixpkgs.nixlore.dev>
References: <34503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34503#issuecomment-364424809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34503&attempt_id=ddbb3562-7132-4b64-bb7d-350492d8ca65)

Partial log (click to expand)
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31/bin/dmg
-- Installing: /nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31/bin/hdutil
-- Installing: /nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31/bin/hfsplus
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31/bin
patching script interpreter paths in /nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31
/nix/store/75vpizdb95j716kp2ffci9linhdvm0w7-libdmg-hfsplus-2016-01-31
```

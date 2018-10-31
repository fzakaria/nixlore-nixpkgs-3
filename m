From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.SharpFont: 3.1.0 -> 4.0.1
Date: Wed, 31 Oct 2018 19:25:17 +0000
Message-ID: <49545.c434816483@nixpkgs.nixlore.dev>
In-Reply-To: <49545@nixpkgs.nixlore.dev>
References: <49545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49545#issuecomment-434816483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49545&attempt_id=4abdd6fb-eb00-4e2e-bca5-c4254be757e4)

Attempted: dotnetPackages.SharpFont

The following builds were skipped because they don't evaluate on x86_64-darwin: openra

Partial log (click to expand)
```
'lib/net45/SharpFont.dll.config' -> '/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1/lib/dotnet/SharpFont/net45/SharpFont.dll.config'
'lib/net45/SharpFont.dll' -> '/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1/lib/dotnet/SharpFont/net45/SharpFont.dll'
'lib/net45/SharpFont.xml' -> '/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1/lib/dotnet/SharpFont/net45/SharpFont.xml'
'config/SharpFont.dll.config' -> '/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1/lib/dotnet/SharpFont/SharpFont.dll.config'
/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1 /private/tmp/nix-build-SharpFont-4.0.1.drv-0
/private/tmp/nix-build-SharpFont-4.0.1.drv-0
glibPreFixupPhase
post-installation fixup
patching script interpreter paths in /nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1
/nix/store/zz30209q62i4aagyavb8zh1ibcks7r44-SharpFont-4.0.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.system_preferences: 1.1.0 -> 1.2.0
Date: Thu, 27 Sep 2018 15:57:15 +0000
Message-ID: <45832.c425147049@nixpkgs.nixlore.dev>
In-Reply-To: <45832@nixpkgs.nixlore.dev>
References: <45832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45832#issuecomment-425147049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45832&attempt_id=bc162dbd-0b3a-4399-9ce2-892a78f9aea7)

Attempted: gnustep.system_preferences

Partial log (click to expand)
```
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/FontModule.prefPane/FontModule
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/TimeZone.prefPane/TimeZone
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/FileSystem.prefPane/FileSystem
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/Volumes.prefPane/Volumes
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/InternetModule.prefPane/InternetModule
shrinking /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib/GNUstep/Bundles/ModifierKeys.prefPane/ModifierKeys
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/lib  /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0/bin
patching script interpreter paths in /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0
checking for references to /build in /nix/store/fb85vdrwcm1dy3nmbi6kfdzcxyg9q6dc-system_preferences-1.2.0...
```

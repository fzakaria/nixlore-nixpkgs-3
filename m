From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-power-manager: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 06:01:07 +0000
Message-ID: <43182.c403264819@nixpkgs.nixlore.dev>
In-Reply-To: <43182@nixpkgs.nixlore.dev>
References: <43182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43182#issuecomment-403264819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43182&attempt_id=b6876c99-9c4b-4de5-bc51-475aa27aa852)

Attempted: mate.mate-power-manager

Partial log (click to expand)
```
shrinking /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/bin/.mate-power-manager-wrapped
shrinking /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/sbin/mate-power-backlight-helper
shrinking /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/libexec/.mate-brightness-applet-wrapped
shrinking /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/libexec/.mate-inhibit-applet-wrapped
gzipping man pages under /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/libexec  /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/bin  /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/sbin 
patching script interpreter paths in /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0
checking for references to /tmp/nix-build-mate-power-manager-1.21.0.drv-0 in /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0...
moving /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/sbin/* to /nix/store/2jczl3z6gcvhy6cdxr6g1rc3n0lk2b7z-mate-power-manager-1.21.0/bin
```

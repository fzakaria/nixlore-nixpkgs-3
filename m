From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: enable usage as a vim plugin
Date: Tue, 29 May 2018 12:28:34 +0000
Message-ID: <40612.c392758233@nixpkgs.nixlore.dev>
In-Reply-To: <40612@nixpkgs.nixlore.dev>
References: <40612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40612#issuecomment-392758233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40612&attempt_id=a117aad9-ba1a-4e85-8a46-8fb3f66724a9)

Attempted: boogie

Partial log (click to expand)
```
Created /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogieVCExpr.pc
Created /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogieVCGeneration.pc
Created /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28/lib/pkgconfig/Provers.SMTLib.pc
'/nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28/lib/dotnet/Boogie/z3.exe' -> '/nix/store/y65qiharylqvvqjklv8bh1bcbwm74j5i-z3-4.6.0/bin/z3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28
patching script interpreter paths in /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28
checking for references to /build in /nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28...
/nix/store/yjadpdsgg6hyds1h71yywczj0rf0fxl2-Boogie-unstable-2018-05-28
```

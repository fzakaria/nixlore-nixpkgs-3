From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boogie: enable usage as a vim plugin
Date: Tue, 29 May 2018 13:07:34 +0000
Message-ID: <40612.c392769024@nixpkgs.nixlore.dev>
In-Reply-To: <40612@nixpkgs.nixlore.dev>
References: <40612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40612#issuecomment-392769024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40612&attempt_id=43cc6bd3-38a9-41bd-9daf-2d2eccc014a6)

Attempted: boogie

Partial log (click to expand)
```
Created /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogieParserHelper.pc
Created /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogiePredication.pc
Created /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogieVCExpr.pc
Created /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/pkgconfig/BoogieVCGeneration.pc
Created /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/pkgconfig/Provers.SMTLib.pc
'/nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28/lib/dotnet/Boogie/z3.exe' -> '/nix/store/qd8ph6bf2d5fcl4d849q9f1pyshfwsnb-z3-4.6.0/bin/z3'
glibPreFixupPhase
post-installation fixup
patching script interpreter paths in /nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28
/nix/store/g9zrgcxv11n8cg6bl9zwf4xrwlkdvfsp-Boogie-unstable-2018-05-28
```

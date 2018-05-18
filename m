From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: disable parallelBuilding to avoid non-deterministic failure
Date: Fri, 18 May 2018 13:59:55 +0000
Message-ID: <40717.c390216323@nixpkgs.nixlore.dev>
In-Reply-To: <40717@nixpkgs.nixlore.dev>
References: <40717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40717#issuecomment-390216323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40717&attempt_id=0877785f-a087-47e7-be13-538b8ff0f74d)

Attempted: inkscape

Partial log (click to expand)
```
            ^
1 warning generated.
  CXX      ui/widget/clipmaskicon.o
  CXX      ui/widget/highlight-picker.o
  CXX      ui/widget/layertypeicon.o
  CXX      ui/widget/insertordericon.o
  CXX      ui/widget/addtoicon.o
  CXX      trace/trace.o
building of '/nix/store/bnb8lnkhb505pw2alim7d2piyxqlbnkb-inkscape-0.92.3.drv' timed out after 1800 seconds
error: build of '/nix/store/bnb8lnkhb505pw2alim7d2piyxqlbnkb-inkscape-0.92.3.drv' failed
```

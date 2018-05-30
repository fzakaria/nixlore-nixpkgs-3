From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine updates
Date: Wed, 30 May 2018 18:57:04 +0000
Message-ID: <41204.c393278009@nixpkgs.nixlore.dev>
In-Reply-To: <41204@nixpkgs.nixlore.dev>
References: <41204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41204#issuecomment-393278009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41204&attempt_id=0587473d-f4fa-4555-a61b-aaabb3a4f5d6)

Attempted: winePackages

Partial log (click to expand)
```
  -g -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
building of '/nix/store/pmk1f2bpl7jj539rp2lyzc55i7s9yiir-wine-3.0.1.drv' timed out after 4000 seconds
gcc -c -o testlist.o testlist.c -I. -I../../../include -D__WINESRC__ -D_REENTRANT -fPIC -Wall -pipe \
  -fno-strict-aliasing -Wdeclaration-after-statement -Wempty-body -Wignored-qualifiers \
  -Wshift-overflow=2 -Wstrict-prototypes -Wtype-limits -Wunused-but-set-parameter -Wvla \
  -Wwrite-strings -Wpointer-arith -Wlogical-op -gdwarf-2 -gstrict-dwarf -fno-omit-frame-pointer \
  -g -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0
building of '/nix/store/hgkg0ifb382llphnl8c1550h3ldgib89-wine-3.9-staging.drv' timed out after 4000 seconds
building of '/nix/store/66xd3v8sp0m31fynjvfnbbyvbqrdsbid-wine-3.9.drv' timed out after 4000 seconds
error: build of '/nix/store/66xd3v8sp0m31fynjvfnbbyvbqrdsbid-wine-3.9.drv', '/nix/store/9q2r2rp0gib456s85vrlfn43v47rkk7r-wine-3.0.1.drv', '/nix/store/ha22srg4wkk4k093qmnpmh0fbhz519f6-wine-3.0.1.drv', '/nix/store/hgkg0ifb382llphnl8c1550h3ldgib89-wine-3.9-staging.drv', '/nix/store/pmk1f2bpl7jj539rp2lyzc55i7s9yiir-wine-3.0.1.drv' failed
```

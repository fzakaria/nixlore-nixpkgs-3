From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.3 -> 2.4
Date: Thu, 15 Mar 2018 11:17:22 +0000
Message-ID: <37090.c373342463@nixpkgs.nixlore.dev>
In-Reply-To: <37090@nixpkgs.nixlore.dev>
References: <37090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37090#issuecomment-373342463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37090&attempt_id=dd3c41e1-983a-4c0a-a6a3-350f422cb6bf)

Attempted: rednotebook

Partial log (click to expand)
```
make[1]: *** [Makefile:16339: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-1.10.4'
make: *** [Makefile:6746: all] Error 2
builder for '/nix/store/w16a2sspzsknag3qpwprh7n8311lf1hg-network-manager-1.10.4.drv' failed with exit code 2
cannot build derivation '/nix/store/rndjdmf1gkyipxlfi7lywvybb2rzgnwl-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hr9gqvvbicapypgad1fhk74jgpbma7ax-glib-networking-2.54.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/52qn8b742r9q2397yc66iwp1gswm2hi7-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/anq1msg4fsimmbm3ykmbwx3y17wng0av-webkitgtk-2.18.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gxqn6xm0shsvpgbpqns1l5gvsdy7rc9a-rednotebook-2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gxqn6xm0shsvpgbpqns1l5gvsdy7rc9a-rednotebook-2.4.drv' failed
```

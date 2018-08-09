From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 11:52:11 +0000
Message-ID: <40826.c411731390@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411731390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40826&attempt_id=cef8b227-217d-402a-844b-16d871cccdb4)

Attempted: biber

Partial log (click to expand)
```
cannot build derivation '/nix/store/2fsps76ja6s4s9c89c3vzkhghsgd82vn-perl5.28.0-Package-DeprecationManager-0.17.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vri2dc7ayhww7qk40fpy0mmxk42g1r6r-perl5.28.0-namespace-autoclean-0.28.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/y1ijidsv6li9a2g8f3xgv8qxi9r27gy3-perl5.28.0-DateTime-Locale-1.22.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/x32n4khwgg3i9fariaa1idkd1xnyc7rz-perl5.28.0-DateTime-TimeZone-2.19.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/1cfviq7labpxkwv7brkrvkvi64ika2c5-perl5.28.0-DateTime-1.49.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vl5hq20kxi0gvcf2j06n2nin5hj6ipy1-perl5.28.0-DateTime-Calendar-Julian-0.04.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gclnpkgc1kq5yr2da8knn8aldk4cb15m-perl5.28.0-DateTime-Format-Strptime-1.75.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gpv229bsh7jcvw0zdkn4pp9zdlyd0lbc-perl5.28.0-DateTime-Format-Builder-0.81.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8ps2g5cm387swvrpplamrvxf82vwp4lv-perl5.28.0-biber-2.11.drv': 46 dependencies couldn't be built
error: build of '/nix/store/8ps2g5cm387swvrpplamrvxf82vwp4lv-perl5.28.0-biber-2.11.drv' failed
```

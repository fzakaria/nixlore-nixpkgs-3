From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boogie: update to 2018-05-28
Date: Mon, 28 May 2018 20:10:30 +0000
Message-ID: <41169.c392596410@nixpkgs.nixlore.dev>
In-Reply-To: <41169@nixpkgs.nixlore.dev>
References: <41169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41169#issuecomment-392596410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41169&attempt_id=e25522c1-de9b-4205-8ca3-77480a387daf)

Attempted: boogie

Partial log (click to expand)
```
make[1]: *** [Makefile:374: all-recursive] Error 1
make[1]: Leaving directory '/build/libgdiplus-2.10.9'
make: *** [Makefile:279: all] Error 2
builder for '/nix/store/97h8sqa3jfxxkqk1yda1gigmsyigf62x-libgdiplus-2.10.9.drv' failed with exit code 2
cannot build derivation '/nix/store/jly54xn8r41b94saiw3hq04bivygyyyv-mono-5.8.0.108.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x5hxmdczlkc1xqzihmcpr6kfwkcwwkl6-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/11741y3r73hff5q902fhc004wjmkc2h5-NUnit-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wranlr0gz8d76l1b3r22g20mvscz8yan-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p636iiamdzk69l2fkaj7y9ijnxnmy4a9-Boogie-unstable-2018-05-28.drv': 4 dependencies couldn't be built
error: build of '/nix/store/p636iiamdzk69l2fkaj7y9ijnxnmy4a9-Boogie-unstable-2018-05-28.drv' failed
```

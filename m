From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.18.0 -> 3.20.0
Date: Wed, 06 Jun 2018 07:23:48 +0000
Message-ID: <41534.c394967643@nixpkgs.nixlore.dev>
In-Reply-To: <41534@nixpkgs.nixlore.dev>
References: <41534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41534#issuecomment-394967643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41534&attempt_id=dc1284a5-3b6a-4c65-865e-315313316c10)

Attempted: mopidy-iris

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4/win32'
make[1]: Leaving directory '/private/tmp/nix-build-librsvg-2.42.4.drv-0/librsvg-2.42.4'
cat: /nix/store/v7gr5riy9xksjkp7b8g335sbw85a69rj-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache: No such file or directory
builder for '/nix/store/p3g1fwz8ricp8fx2l309s3n56m4na24x-librsvg-2.42.4.drv' failed with exit code 1
cannot build derivation '/nix/store/wfncfl3k61k1pv2zi0b1k78mb54vjbm6-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7dkcav8gs74i1bqjwnnw3v360838d5i-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jifdrsf92dq2kj2721jlcmznz3rrhsxk-mopidy-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8q4gdxwa4i0nvgblvzrpwnjla1wlc3yc-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pb1d76a1mkhlnyngpd3nnrk6agb2kk74-Mopidy-Iris-3.20.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/pb1d76a1mkhlnyngpd3nnrk6agb2kk74-Mopidy-Iris-3.20.0.drv' failed
```

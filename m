From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix build by adding mesa_noglu for dri package
Date: Sun, 13 May 2018 13:49:27 +0000
Message-ID: <40438.c388628179@nixpkgs.nixlore.dev>
In-Reply-To: <40438@nixpkgs.nixlore.dev>
References: <40438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40438#issuecomment-388628179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40438&attempt_id=fc82d75d-0091-4ec0-924c-63719ebebbbf)

Attempted: xorg.xorgserver

Partial log (click to expand)
```
copying path '/nix/store/30gji627150ii5nzl9clh7gzkb2ym6cn-apple-framework-CoreServices' from 'https://cache.nixos.org'...
copying path '/nix/store/2gwyz8nh8bkr0ncws5dxw17y3ah5pqks-apple-lib-xpc' from 'https://cache.nixos.org'...
copying path '/nix/store/bpy9jaq47ndxz1bibss7d8q7j7sspj0i-apple-framework-IOSurface' from 'https://cache.nixos.org'...
copying path '/nix/store/mn1m357hmxh6w3wvpwf6qwi0z79i8b3p-apple-framework-CoreGraphics' from 'https://cache.nixos.org'...
copying path '/nix/store/ff5ic7wzd711nzvn1k2232k5hrwnm9n6-apple-framework-CoreText' from 'https://cache.nixos.org'...
copying path '/nix/store/b3bmvjazj0advcxck5fx1cqyfvf1xblq-apple-framework-ImageIO' from 'https://cache.nixos.org'...
copying path '/nix/store/9szr7ia76n34kvs6iwv9zvd3xmbhfv6q-apple-framework-ApplicationServices' from 'https://cache.nixos.org'...
copying path '/nix/store/mip6m99gl0d3n1dc5d4axc6lmb26j5hg-apple-framework-Foundation' from 'https://cache.nixos.org'...
copying path '/nix/store/3yp2c2jwsg6n86gmd2w0g54pljm0sc8a-xorg-server-1.18.4' from 'https://cache.nixos.org'...
/nix/store/3yp2c2jwsg6n86gmd2w0g54pljm0sc8a-xorg-server-1.18.4
```

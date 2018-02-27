From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Tue, 27 Feb 2018 02:58:34 +0000
Message-ID: <35450.c368730330@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368730330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=be36051c-56cc-4f05-b96a-0575e24e7adb)

Partial log (click to expand)
```
cannot build derivation '/nix/store/l0y8axrl76193ajv5cyhk7jbzx4axhq1-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8py9i1sxksyjiimnskilhcjiqvz68g08-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/f0pg5l7rp68xhi6m7l23kgnmkvdmpj0w-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y9im4a59ig0wfvp332bcfsh2kiincdlg-libpng-apng-1.6.34.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8qlsfagzkz4s01fj2d1d6wy3psjgypry-unzip-6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/brldapwhv9bqxfndcsqgd472av382ais-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/22c87286av8qxn0l0xjfgr3c7avi913y-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2rsy0mjfhgkrjyli9nmxmna78fw99hsv-freetype-2.7.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qa1vdh409i1mp4v4cbv8jszkqg585z05-zulu1.8.0_121-8.20.0.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/qa1vdh409i1mp4v4cbv8jszkqg585z05-zulu1.8.0_121-8.20.0.5.drv' failed
```

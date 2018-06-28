From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Upstream PLIST handling
Date: Thu, 28 Jun 2018 15:35:02 +0000
Message-ID: <42669.c401077184@nixpkgs.nixlore.dev>
In-Reply-To: <42669@nixpkgs.nixlore.dev>
References: <42669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42669#issuecomment-401077184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42669&attempt_id=ae9c20c1-d65a-4ec1-838b-eb39e9b6e7f5)

Attempted: xcbuild

Partial log (click to expand)
```
copying path '/nix/store/va9b2y3kvyjdhx48jwz624kxbs0hs68g-gperf-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j73q6p96fps8b0xwv7kjic9jglrafb6d-unifdef-2.6' from 'https://cache.nixos.org'...
building '/nix/store/4wnyzai7l4cmjhpi1xgd833wh45m5dxi-nixpkgs.xctoolchain.drv'...
building '/nix/store/ihiffqf9xpsq0dbkpaz8xpak91sd8xfn-xcbuild-wrapper-0.1.2-pre.drv'...
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mk32zacn7i3lz9anb2xji35r0xkgv43i-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/mk32zacn7i3lz9anb2xji35r0xkgv43i-xcbuild-wrapper-0.1.2-pre
/nix/store/mk32zacn7i3lz9anb2xji35r0xkgv43i-xcbuild-wrapper-0.1.2-pre
```

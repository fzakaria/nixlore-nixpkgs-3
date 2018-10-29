From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Package scuttlebot
Date: Mon, 29 Oct 2018 10:16:54 +0000
Message-ID: <43661.c433856855@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661#issuecomment-433856855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43661&attempt_id=af9cc7a5-f3ef-4eb1-9df5-9f218c6f32b1)

Attempted: nodePackages.scuttlebot

Partial log (click to expand)
```
npm ERR! sodium-native@2.2.2 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the sodium-native@2.2.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2018-10-29T10_16_53_699Z-debug.log
builder for '/nix/store/2dblbvxnrl2zr14x0nabmk0qxdpq0xp9-node-scuttlebot-13.0.1.drv' failed with exit code 1
error: build of '/nix/store/2dblbvxnrl2zr14x0nabmk0qxdpq0xp9-node-scuttlebot-13.0.1.drv' failed
```

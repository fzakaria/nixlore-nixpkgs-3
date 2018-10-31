From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuttlebot: add native build dependencies
Date: Wed, 31 Oct 2018 19:04:52 +0000
Message-ID: <49471.c434809907@nixpkgs.nixlore.dev>
In-Reply-To: <49471@nixpkgs.nixlore.dev>
References: <49471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49471#issuecomment-434809907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49471&attempt_id=e4818a07-ef28-45ab-8fc2-8d36ce2fc087)

Attempted: nodePackages.scuttlebot

Partial log (click to expand)
```
npm ERR! leveldown@3.0.2 install: `prebuild-install || node-gyp rebuild`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the leveldown@3.0.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-node-scuttlebot-13.0.0.drv-0/.npm/_logs/2018-10-31T22_24_11_316Z-debug.log
builder for '/nix/store/288ynkc38bkc9fpy1lh250mdkp0am1qf-node-scuttlebot-13.0.0.drv' failed with exit code 1
error: build of '/nix/store/288ynkc38bkc9fpy1lh250mdkp0am1qf-node-scuttlebot-13.0.0.drv' failed
```

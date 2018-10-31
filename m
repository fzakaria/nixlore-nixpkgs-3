From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuttlebot: add native build dependencies
Date: Wed, 31 Oct 2018 19:05:55 +0000
Message-ID: <49471.c434810235@nixpkgs.nixlore.dev>
In-Reply-To: <49471@nixpkgs.nixlore.dev>
References: <49471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49471#issuecomment-434810235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49471&attempt_id=7d4033c9-24fd-4fc5-91b0-0cc6eb15db49)

Attempted: nodePackages.scuttlebot

Partial log (click to expand)
```
npm ERR! sodium-native@2.2.2 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the sodium-native@2.2.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2018-10-31T19_05_55_441Z-debug.log
builder for '/nix/store/j03m9vxzvyknamdggdjr9ypqx2zdms6c-node-scuttlebot-13.0.0.drv' failed with exit code 1
error: build of '/nix/store/j03m9vxzvyknamdggdjr9ypqx2zdms6c-node-scuttlebot-13.0.0.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Package scuttlebot
Date: Mon, 29 Oct 2018 10:13:22 +0000
Message-ID: <43661.c433855786@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661#issuecomment-433855786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43661&attempt_id=8a4d0275-6dc5-430d-9db7-2a6ae3b0bbd3)

Attempted: nodePackages.scuttlebot

Partial log (click to expand)
```
npm ERR! leveldown@3.0.2 install: `prebuild-install || node-gyp rebuild`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the leveldown@3.0.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-node-scuttlebot-13.0.1.drv-0/.npm/_logs/2018-10-29T12_36_29_666Z-debug.log
builder for '/nix/store/d3w9ykclvl7y4rpwvvfxmsjyqqvr7a97-node-scuttlebot-13.0.1.drv' failed with exit code 1
error: build of '/nix/store/d3w9ykclvl7y4rpwvvfxmsjyqqvr7a97-node-scuttlebot-13.0.1.drv' failed
```

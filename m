From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ssb: add build dependency
Date: Tue, 30 Oct 2018 18:22:41 +0000
Message-ID: <49473.c434415470@nixpkgs.nixlore.dev>
In-Reply-To: <49473@nixpkgs.nixlore.dev>
References: <49473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49473#issuecomment-434415470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49473&attempt_id=434f79ef-19ab-41be-8e5d-981c8401d471)

Attempted: nodePackages.git-ssb

Partial log (click to expand)
```
npm ERR! sodium-native@2.2.2 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the sodium-native@2.2.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2018-10-30T18_22_40_557Z-debug.log
builder for '/nix/store/abm9k7n6fjq44aj46jdflj9licgd0g9b-node-git-ssb-2.3.6.drv' failed with exit code 1
error: build of '/nix/store/abm9k7n6fjq44aj46jdflj9licgd0g9b-node-git-ssb-2.3.6.drv' failed
```

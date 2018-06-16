From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] meguca: 2018-05-26 -> 2018-06-11
Date: Sat, 16 Jun 2018 03:29:08 +0000
Message-ID: <41823.c397783105@nixpkgs.nixlore.dev>
In-Reply-To: <41823@nixpkgs.nixlore.dev>
References: <41823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41823#issuecomment-397783105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41823&attempt_id=d64d22c7-ce01-4bc1-b725-ed523482ee15)

Attempted: meguca

Partial log (click to expand)
```
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/json5/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/user-home/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/typescript/bin/tsserver: interpreter directive changed from "/usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/typescript/bin/tsc: interpreter directive changed from "/usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/gulp-uglify/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
/nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7/lib/node_modules/meguca/node_modules/atob/bin/atob.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/s4ifl8s2jj1nqkssl5lfx8qhx9d6zam8-nodejs-6.14.2/bin/node"
checking for references to /build in /nix/store/n1vfdkn2fw8sm9sb1jis9jpwlpicwfvd-node-meguca-1.0.7...
cannot build derivation '/nix/store/f6qav3znhab37fyjzc24bjazl0fwncwf-meguca-unstable-2018-06-11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f6qav3znhab37fyjzc24bjazl0fwncwf-meguca-unstable-2018-06-11.drv' failed
```

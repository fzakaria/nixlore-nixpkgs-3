From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump GHCJS 8.4
Date: Thu, 22 Nov 2018 11:21:10 +0000
Message-ID: <50879.c440999470@nixpkgs.nixlore.dev>
In-Reply-To: <50879@nixpkgs.nixlore.dev>
References: <50879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50879#issuecomment-440999470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50879&attempt_id=4c69f999-4000-49b2-8855-824c734fe930)

Attempted: haskell.compiler.ghcjs84

Partial log (click to expand)
```
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/esprima/bin/esparse.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/har-validator/bin/har-validator: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/source-map/test/run-tests.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/ghcjs-node/node_modules/uuid/bin/uuid: interpreter directive changed from "/usr/bin/env node" to "/nix/store/2wm0059s37nmyqb0qxlsdmcj0d4hlf2a-nodejs-8.12.0/bin/node"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1/lib/ghcjs-8.4.0.1/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/qgkasjxar9gmq1da4v7nxh0qsnlp7904-ghcjs-8.4.0.1
```

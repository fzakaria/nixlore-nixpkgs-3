From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHCJS: Fix GHCJS with haddock-library-1.4.3
Date: Mon, 02 Apr 2018 19:57:50 +0000
Message-ID: <37842.c378026446@nixpkgs.nixlore.dev>
In-Reply-To: <37842@nixpkgs.nixlore.dev>
References: <37842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37842#issuecomment-378026446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37842&attempt_id=8d240a06-efbf-484d-b1eb-e7fa96f363e9)

Attempted: haskell.compiler.ghcjsHEAD

Partial log (click to expand)
```
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/har-validator/bin/har-validator: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/source-map/test/run-tests.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/node_modules/uuid/bin/uuid: interpreter directive changed from "/usr/bin/env node" to "/nix/store/yq43w6hvqbcjlvafcnq3ni7d2g96kxf3-nodejs-6.14.1/bin/node"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/ghcjs-node/update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323/lib/ghcjs-0.2.020170323/shims/utils/threefish/build_threefish_block.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/xgcyl3yf9r131bl8y0i6dcq8bkz1jzrh-ghcjs-0.2.020170323
```

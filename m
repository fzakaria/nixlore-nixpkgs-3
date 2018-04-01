From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nodePackages vue-cli: init at 2.9.3
Date: Sun, 01 Apr 2018 11:34:25 +0000
Message-ID: <36391.c377780620@nixpkgs.nixlore.dev>
In-Reply-To: <36391@nixpkgs.nixlore.dev>
References: <36391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36391#issuecomment-377780620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36391&attempt_id=73d538f0-1cd6-4364-a5d9-194949dd5db7)

Attempted: nodePackages.vue-cli

Partial log (click to expand)
```
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/5n3na4aci7bk3j25jjv11inp24af2ri6-nodejs-6.14.1/bin/node"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/performance-now/test/scripts/delayed-call.coffee: interpreter directive changed from "/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/performance-now/test/scripts/delayed-require.coffee: interpreter directive changed from "/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/performance-now/test/scripts/difference.coffee: interpreter directive changed from "/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/performance-now/test/scripts/initial-value.coffee: interpreter directive changed from "/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/5n3na4aci7bk3j25jjv11inp24af2ri6-nodejs-6.14.1/bin/node"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/win-fork/bin/win-line-endings: interpreter directive changed from "/usr/bin/env node" to "/nix/store/5n3na4aci7bk3j25jjv11inp24af2ri6-nodejs-6.14.1/bin/node"
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3/lib/node_modules/vue-cli/node_modules/win-fork/bin/win-spawn: interpreter directive changed from "/usr/bin/env node" to "/nix/store/5n3na4aci7bk3j25jjv11inp24af2ri6-nodejs-6.14.1/bin/node"
checking for references to /build in /nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3...
/nix/store/fl5yjmxq80jm1sz2f1r65gz2pa0fa4b8-node-vue-cli-2.9.3
```

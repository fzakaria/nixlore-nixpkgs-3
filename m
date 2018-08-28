From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 10:29:39 +0000
Message-ID: <45700.c416533359@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416533359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45700&attempt_id=918ac639-74a0-4488-8eed-30d44146da35)

Attempted: quassel-webserver

Partial log (click to expand)
```
shrinking /nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/bufferutil/build/Release/obj.target/bufferutil.node
shrinking /nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/bufferutil/build/Release/bufferutil.node
patching script interpreter paths in /nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8
/nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/acorn-globals/node_modules/acorn/bin/acorn: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9108j75r764a57vc83rag5wm6jk15ab8-nodejs-8.11.4/bin/node"
/nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/9108j75r764a57vc83rag5wm6jk15ab8-nodejs-8.11.4/bin/node"
/nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9108j75r764a57vc83rag5wm6jk15ab8-nodejs-8.11.4/bin/node"
/nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8/lib/node_modules/quassel-webserver/node_modules/is-expression/node_modules/acorn/bin/acorn: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9108j75r764a57vc83rag5wm6jk15ab8-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8...
wrong ELF type
/nix/store/8110hcviflmls1z6c85ibqrylkcppw66-node-quassel-webserver-2.2.8
```

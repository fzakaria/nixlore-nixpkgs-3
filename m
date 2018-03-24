From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.swagger: init at 0.7.5
Date: Sat, 24 Mar 2018 20:03:25 +0000
Message-ID: <37727.c375920987@nixpkgs.nixlore.dev>
In-Reply-To: <37727@nixpkgs.nixlore.dev>
References: <37727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37727#issuecomment-375920987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37727&attempt_id=9a41cd50-2bab-4434-87c9-ac54a65493f0)

Attempted: nodePackages_8_x.swagger

Partial log (click to expand)
```
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/esprima/bin/esparse.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/swagger-tools/node_modules/mime/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from " /usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5/lib/node_modules/swagger/node_modules/z-schema/bin/z-schema: interpreter directive changed from "/usr/bin/env node" to "/nix/store/w1in3cjcqlxkf35y6bd3wk7zw58dnlw8-nodejs-8.10.0/bin/node"
/nix/store/5bkkrz4bg6i5h09bwxjyc0db8757609x-node-swagger-0.7.5
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 06:33:14 +0000
Message-ID: <35063.c366421237@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-366421237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=1bd97048-3b76-4f52-951d-da70bed378b1)

Partial log (click to expand)
```
patching script interpreter paths in .
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/sh"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/0qp6kmkrx0mqyqrfj781yw3kp2wbkf7y-nodejs-6.12.3/bin/node"
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/0qp6kmkrx0mqyqrfj781yw3kp2wbkf7y-nodejs-6.12.3/bin/node"
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/0qp6kmkrx0mqyqrfj781yw3kp2wbkf7y-nodejs-6.12.3/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wxsxbvnnzxgyhx5s4kd1yazkm5gwqdcb-node-yarn-1.3.2
patching script interpreter paths in /nix/store/wxsxbvnnzxgyhx5s4kd1yazkm5gwqdcb-node-yarn-1.3.2
checking for references to /tmp/nix-build-node-yarn-1.3.2.drv-0 in /nix/store/wxsxbvnnzxgyhx5s4kd1yazkm5gwqdcb-node-yarn-1.3.2...
/nix/store/wxsxbvnnzxgyhx5s4kd1yazkm5gwqdcb-node-yarn-1.3.2
```

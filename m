From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 13:46:26 +0000
Message-ID: <35063.c386606306@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-386606306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=e45ede12-f0c8-4d3f-af16-c9ffaf8d3c5f)

Attempted: nodePackages.yarn

Partial log (click to expand)
```
patching script interpreter paths in .
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n551dzfr51dhy6sbi6gfgfqjwzqhldxi-node-yarn-1.6.0
patching script interpreter paths in /nix/store/n551dzfr51dhy6sbi6gfgfqjwzqhldxi-node-yarn-1.6.0
checking for references to /build in /nix/store/n551dzfr51dhy6sbi6gfgfqjwzqhldxi-node-yarn-1.6.0...
/nix/store/n551dzfr51dhy6sbi6gfgfqjwzqhldxi-node-yarn-1.6.0
```

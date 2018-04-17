From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.5.1 -> 1.6.0
Date: Tue, 17 Apr 2018 02:35:29 +0000
Message-ID: <39034.c381812568@nixpkgs.nixlore.dev>
In-Reply-To: <39034@nixpkgs.nixlore.dev>
References: <39034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39034#issuecomment-381812568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39034&attempt_id=7563c0ce-150c-477c-b0f1-ab6af35806c7)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/libexec  /nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/bin
patching script interpreter paths in /nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0
/nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
/nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
/nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gkcz8nnk0phqq8fmnyjjmkg7ds7qwd74-nodejs-6.14.1/bin/node"
checking for references to /build in /nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0...
/nix/store/fsc96x8i83g6w8m2my2fbqy051y8axlf-yarn-1.6.0
```

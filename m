From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.12.1 -> 1.12.3
Date: Thu, 08 Nov 2018 17:57:48 +0000
Message-ID: <49924.c437096322@nixpkgs.nixlore.dev>
In-Reply-To: <49924@nixpkgs.nixlore.dev>
References: <49924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49924#issuecomment-437096322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49924&attempt_id=1eda493d-8e40-4b98-8484-8ddf4edfd1cb)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/libexec  /nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/bin
patching script interpreter paths in /nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3
/nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/z7jgl3a5l3nll0pdx6140a3v2sriq96z-nodejs-8.12.0/bin/node"
/nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/z7jgl3a5l3nll0pdx6140a3v2sriq96z-nodejs-8.12.0/bin/node"
/nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/z7jgl3a5l3nll0pdx6140a3v2sriq96z-nodejs-8.12.0/bin/node"
checking for references to /build in /nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3...
/nix/store/3ma67d07x96czzikig0ac4l4syw07rr8-yarn-1.12.3
```

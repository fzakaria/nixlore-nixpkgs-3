From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.6.0 -> 1.7.0
Date: Thu, 24 May 2018 06:42:24 +0000
Message-ID: <41011.c391606361@nixpkgs.nixlore.dev>
In-Reply-To: <41011@nixpkgs.nixlore.dev>
References: <41011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41011#issuecomment-391606361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41011&attempt_id=96b23611-2aec-4a85-a3b7-b05303efa52e)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/libexec  /nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/bin
patching script interpreter paths in /nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0
/nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gmbw1ckmmn67wfl71mrnzmmc6nf6369d-nodejs-8.11.1/bin/node"
/nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gmbw1ckmmn67wfl71mrnzmmc6nf6369d-nodejs-8.11.1/bin/node"
/nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/gmbw1ckmmn67wfl71mrnzmmc6nf6369d-nodejs-8.11.1/bin/node"
/nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0...
/nix/store/dlkfwqpgmdid3kxci9bb55s5lj69mk78-yarn-1.7.0
```

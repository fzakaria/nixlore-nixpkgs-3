From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.8.0 -> 1.9.2
Date: Sat, 28 Jul 2018 10:56:17 +0000
Message-ID: <44174.c408599293@nixpkgs.nixlore.dev>
In-Reply-To: <44174@nixpkgs.nixlore.dev>
References: <44174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44174#issuecomment-408599293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44174&attempt_id=8002b6d8-6847-4a14-ba96-9c2ba0b7e8ac)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/libexec  /nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/bin
patching script interpreter paths in /nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2
/nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9057682vc41gnwcrb9211kjrnjn3fdnx-nodejs-8.11.3/bin/node"
/nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9057682vc41gnwcrb9211kjrnjn3fdnx-nodejs-8.11.3/bin/node"
/nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
/nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9057682vc41gnwcrb9211kjrnjn3fdnx-nodejs-8.11.3/bin/node"
checking for references to /build in /nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2...
/nix/store/gyr75k2gsv4r0w4xrw0kl1w88ln7iyzm-yarn-1.9.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.5.1 -> 1.6.0
Date: Mon, 16 Apr 2018 10:52:08 +0000
Message-ID: <38997.c381559660@nixpkgs.nixlore.dev>
In-Reply-To: <38997@nixpkgs.nixlore.dev>
References: <38997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38997#issuecomment-381559660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38997&attempt_id=bbb46ba5-f576-428a-803e-ae31a6cf951b)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/libexec  /nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/bin
patching script interpreter paths in /nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0
/nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9g0ikfgk29hpv7am00jccq604876cbwg-nodejs-6.14.1/bin/node"
/nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9g0ikfgk29hpv7am00jccq604876cbwg-nodejs-6.14.1/bin/node"
/nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/9g0ikfgk29hpv7am00jccq604876cbwg-nodejs-6.14.1/bin/node"
checking for references to /build in /nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0...
/nix/store/78c9vkragzkghh7w1kvlh5gz22yar41y-yarn-1.6.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Thu, 27 Sep 2018 17:52:55 +0000
Message-ID: <47405.c425184818@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425184818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=a0bf8dac-ea28-40e1-839c-b3925d4584b1)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/libexec  /nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/bin
patching script interpreter paths in /nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1
/nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/1q63wrdf11d7jl2pbgwpdxs69a17il6g-nodejs-8.11.4/bin/node"
/nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/1q63wrdf11d7jl2pbgwpdxs69a17il6g-nodejs-8.11.4/bin/node"
/nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/1q63wrdf11d7jl2pbgwpdxs69a17il6g-nodejs-8.11.4/bin/node"
/nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1...
/nix/store/kaggjy67p3qf1y0k4a8ifvk3kg4hi8ll-yarn-1.10.1
```

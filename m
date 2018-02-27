From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.3.2 -> 1.5.1
Date: Tue, 27 Feb 2018 13:23:08 +0000
Message-ID: <35847.c368871388@nixpkgs.nixlore.dev>
In-Reply-To: <35847@nixpkgs.nixlore.dev>
References: <35847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35847#issuecomment-368871388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35847&attempt_id=96eeed8e-d999-4606-8862-54ceaf55622c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/libexec  /nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/bin 
patching script interpreter paths in /nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1
/nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/wdd4ma2x1dz36wc08g78n536glzv075q-nodejs-6.13.0/bin/node"
/nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/wdd4ma2x1dz36wc08g78n536glzv075q-nodejs-6.13.0/bin/node"
/nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/wdd4ma2x1dz36wc08g78n536glzv075q-nodejs-6.13.0/bin/node"
checking for references to /tmp/nix-build-yarn-1.5.1.drv-0 in /nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1...
/nix/store/i7znsp2g31h345r9zajvpj26iffa07xl-yarn-1.5.1
```

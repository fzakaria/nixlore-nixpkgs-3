From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.12.1 -> 1.12.3
Date: Thu, 08 Nov 2018 17:53:02 +0000
Message-ID: <49924.c437094813@nixpkgs.nixlore.dev>
In-Reply-To: <49924@nixpkgs.nixlore.dev>
References: <49924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49924#issuecomment-437094813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49924&attempt_id=f8422bc0-2e6e-4d28-99e5-feabc79a939b)

Attempted: yarn

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/libexec  /nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/bin
patching script interpreter paths in /nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3
/nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g4lfl9akh2ygz53xy0m0p0b42mdldfm7-nodejs-8.12.0/bin/node"
/nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g4lfl9akh2ygz53xy0m0p0b42mdldfm7-nodejs-8.12.0/bin/node"
/nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g4lfl9akh2ygz53xy0m0p0b42mdldfm7-nodejs-8.12.0/bin/node"
/nix/store/2v4rzm64alwrzk1wyg13s6p0r99xqz2r-yarn-1.12.3
```

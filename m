From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Tue, 27 Feb 2018 01:22:35 +0000
Message-ID: <35568.c368712693@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368712693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=4bb15030-efa8-47ea-a624-6a27fb7477c7)

Partial log (click to expand)
```
/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/lib/node_modules/npm/node_modules/semver/bin/semver: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin/node"
/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/lib/node_modules/npm/node_modules/which/bin/which: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin/node"
/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin/node"
/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin/node"
post-installation fixup
gzipping man pages under /nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/lib  /nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0/bin
patching script interpreter paths in /nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0
/nix/store/7rba6g76nn731kbhyc1kka2hkrfk0v6y-nodejs-6.13.0
```

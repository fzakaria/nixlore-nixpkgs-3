From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: ship with development headers
Date: Sun, 25 Feb 2018 22:22:24 +0000
Message-ID: <35568.c368350655@nixpkgs.nixlore.dev>
In-Reply-To: <35568@nixpkgs.nixlore.dev>
References: <35568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35568#issuecomment-368350655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35568&attempt_id=8e609cbc-1e64-4684-8d59-979656e4f4cd)

Partial log (click to expand)
```
/nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/lib/node_modules/npm/scripts/maketest: interpreter directive changed from "/usr/bin/env node" to "/nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/bin/node"
/nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/lib/node_modules/npm/scripts/index-build.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0
shrinking /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/bin/node
gzipping man pages under /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/lib  /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0/bin 
patching script interpreter paths in /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0
checking for references to /tmp/nix-build-nodejs-6.13.0.drv-0 in /nix/store/zpa0sg1q6l7hls48nxyamj9za5al6db4-nodejs-6.13.0...
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.3.2 -> 1.5.1
Date: Tue, 27 Feb 2018 13:18:22 +0000
Message-ID: <35847.c368870063@nixpkgs.nixlore.dev>
In-Reply-To: <35847@nixpkgs.nixlore.dev>
References: <35847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35847#issuecomment-368870063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35847&attempt_id=3f059a36-3fa1-48d9-8afd-ad1a0b1ad5db)

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/libexec  /nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/bin
patching script interpreter paths in /nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1
/nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fw6rg76wa6k83zr358w9xcpy5szx0ma0-nodejs-6.13.0/bin/node"
/nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fw6rg76wa6k83zr358w9xcpy5szx0ma0-nodejs-6.13.0/bin/node"
/nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fw6rg76wa6k83zr358w9xcpy5szx0ma0-nodejs-6.13.0/bin/node"
/nix/store/65sdcr5rkwdh2jjnknynzdhmfv99fcyx-yarn-1.5.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.10.1 -> 1.12.1
Date: Thu, 01 Nov 2018 22:49:38 +0000
Message-ID: <49616.c435213169@nixpkgs.nixlore.dev>
In-Reply-To: <49616@nixpkgs.nixlore.dev>
References: <49616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49616#issuecomment-435213169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49616&attempt_id=1bce95d5-2987-46e9-a354-17e3a9828d73)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0
/nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/5vmnf0qfqynha53a2jg0n7b8cxjwbcf9-nodejs-8.12.0/bin/node"
checking for references to /build in /nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0...
/nix/store/had9m4hz3zagmic6w77nn597w59q0j25-yarn-1.12.1
/nix/store/s1l10fhawq1w3dy4m91xpa00wml1b6sa-yarn2nix-1.0.0
```

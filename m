From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.12.1 -> 1.12.3
Date: Thu, 08 Nov 2018 17:53:44 +0000
Message-ID: <49924.c437095026@nixpkgs.nixlore.dev>
In-Reply-To: <49924@nixpkgs.nixlore.dev>
References: <49924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49924#issuecomment-437095026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49924&attempt_id=e895a445-17f3-4ad8-bf60-71163d364317)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/libexec  /nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/bin
patching script interpreter paths in /nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3
/nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/3f0g2fxfwbr1fbfqy4a93msvh5n1lcyv-nodejs-8.12.0/bin/node"
/nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/3f0g2fxfwbr1fbfqy4a93msvh5n1lcyv-nodejs-8.12.0/bin/node"
/nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/3f0g2fxfwbr1fbfqy4a93msvh5n1lcyv-nodejs-8.12.0/bin/node"
checking for references to /build in /nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3...
/nix/store/s2ics3vkdln2k2li0wsz64rkrk7dpca5-yarn-1.12.3
```

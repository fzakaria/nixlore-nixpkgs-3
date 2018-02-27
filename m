From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.3.2 -> 1.5.1
Date: Tue, 27 Feb 2018 16:11:16 +0000
Message-ID: <35847.c368931793@nixpkgs.nixlore.dev>
In-Reply-To: <35847@nixpkgs.nixlore.dev>
References: <35847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35847#issuecomment-368931793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35847&attempt_id=c786d25a-b0dd-4683-906e-47f64289bf8b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/libexec  /nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/bin
patching script interpreter paths in /nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1
/nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin/node"
/nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin/node"
/nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/ygaswcr6xmwypzms32dglzb9ck26wn5k-nodejs-6.13.0/bin/node"
/nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1...
/nix/store/ay6kpgz7an4rmfng7awcq1agk2fc02hx-yarn-1.5.1
```

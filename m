From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.7.0 -> 1.8.0
Date: Wed, 13 Jun 2018 11:06:12 +0000
Message-ID: <41895.c396899892@nixpkgs.nixlore.dev>
In-Reply-To: <41895@nixpkgs.nixlore.dev>
References: <41895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41895#issuecomment-396899892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41895&attempt_id=c09b8ae4-d134-4c18-9753-600f7e337c3f)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0
/nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/a3wjipkj72fgnq9lrswcdcchcr8z6qqh-nodejs-8.11.2/bin/node"
checking for references to /build in /nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0...
/nix/store/2aky77k54n1baqc91vxlynvr4y7phlhh-yarn-1.8.0
/nix/store/b9xk6m3pbk72dbpv0sm46jhf8n9xj7nz-yarn2nix-1.0.0
```

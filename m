From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.8.0 -> 1.9.2
Date: Sat, 28 Jul 2018 10:56:29 +0000
Message-ID: <44174.c408599297@nixpkgs.nixlore.dev>
In-Reply-To: <44174@nixpkgs.nixlore.dev>
References: <44174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44174#issuecomment-408599297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44174&attempt_id=68e4c2fe-1c63-4c0a-8909-95f78ddbaf82)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/libexec  /nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/bin
patching script interpreter paths in /nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2
/nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kvlzhp25gy1hs52hys73vbsxh0jvhglb-nodejs-8.11.3/bin/node"
/nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kvlzhp25gy1hs52hys73vbsxh0jvhglb-nodejs-8.11.3/bin/node"
/nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kvlzhp25gy1hs52hys73vbsxh0jvhglb-nodejs-8.11.3/bin/node"
checking for references to /build in /nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2...
/nix/store/gv3mbqfcv5ld1xj7iybwcqihx8n4bd0p-yarn-1.9.2
```

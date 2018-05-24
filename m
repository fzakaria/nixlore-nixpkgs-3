From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.6.0 -> 1.7.0
Date: Thu, 24 May 2018 06:43:10 +0000
Message-ID: <41011.c391606525@nixpkgs.nixlore.dev>
In-Reply-To: <41011@nixpkgs.nixlore.dev>
References: <41011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41011#issuecomment-391606525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41011&attempt_id=5e7eb2c7-bdf9-4fa2-a1b5-b1dcdc8bd386)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/libexec  /nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/bin
patching script interpreter paths in /nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0
/nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/sjgchfkfhrs902ycsiacskm6g5zvz0cc-nodejs-8.11.1/bin/node"
/nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/sjgchfkfhrs902ycsiacskm6g5zvz0cc-nodejs-8.11.1/bin/node"
/nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/sjgchfkfhrs902ycsiacskm6g5zvz0cc-nodejs-8.11.1/bin/node"
checking for references to /build in /nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0...
/nix/store/9bmip6p8izqf75gzgik2jyqgq1p9in95-yarn-1.7.0
```

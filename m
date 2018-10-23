From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add platforms
Date: Tue, 23 Oct 2018 20:33:34 +0000
Message-ID: <48912.c432408875@nixpkgs.nixlore.dev>
In-Reply-To: <48912@nixpkgs.nixlore.dev>
References: <48912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48912#issuecomment-432408875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48912&attempt_id=8d93983b-a54e-4a9f-918f-90b11eabec83)

Attempted: yarn

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/libexec  /nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/bin
patching script interpreter paths in /nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1
/nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/bhrkcd296s1if4fq04pybqzdv5br3917-nodejs-8.12.0/bin/node"
/nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/bhrkcd296s1if4fq04pybqzdv5br3917-nodejs-8.12.0/bin/node"
/nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/bhrkcd296s1if4fq04pybqzdv5br3917-nodejs-8.12.0/bin/node"
/nix/store/cmz9zmi75bb8pvzzbx5arlw8hk6s0vvn-yarn-1.10.1
```

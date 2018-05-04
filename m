From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 13:48:03 +0000
Message-ID: <35063.c386606784@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-386606784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=b560beea-0fca-4300-ab8a-f313eadcd03b)

Attempted: nodePackages.yarn

Partial log (click to expand)
```
unpacking source archive /nix/store/cl1gssw8i9hc8pwpgwaaf75z5k8fk4nd-yarn-1.6.0.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
post-installation fixup
patching script interpreter paths in /nix/store/hbc2izis3s0vlj64g7s1kx2qnq996gbj-node-yarn-1.6.0
/nix/store/hbc2izis3s0vlj64g7s1kx2qnq996gbj-node-yarn-1.6.0
```

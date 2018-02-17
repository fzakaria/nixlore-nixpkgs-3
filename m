From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 06:33:23 +0000
Message-ID: <35063.c366421252@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-366421252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=8a765de4-dd48-4087-b11c-f15a518dfd3e)

Partial log (click to expand)
```
unpacking source archive /nix/store/112njfl8y65ynwdr9njffid32z7cgsvc-yarn-1.3.2.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/06302fw8ik0nai9asn1zga64g88c2ifc-nodejs-6.12.3/bin/node"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/06302fw8ik0nai9asn1zga64g88c2ifc-nodejs-6.12.3/bin/node"
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/06302fw8ik0nai9asn1zga64g88c2ifc-nodejs-6.12.3/bin/node"
post-installation fixup
patching script interpreter paths in /nix/store/fxyghd2h5hrd8f465xpvrx66xz18gg3l-node-yarn-1.3.2
/nix/store/fxyghd2h5hrd8f465xpvrx66xz18gg3l-node-yarn-1.3.2
```

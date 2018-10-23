From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add platforms
Date: Tue, 23 Oct 2018 19:57:17 +0000
Message-ID: <48912.c432395895@nixpkgs.nixlore.dev>
In-Reply-To: <48912@nixpkgs.nixlore.dev>
References: <48912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48912#issuecomment-432395895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48912&attempt_id=b4e5a6a1-f888-4b09-a1f4-a97141e511aa)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/libexec  /nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/bin
patching script interpreter paths in /nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1
/nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4m537rp5vr3vwdvi324zzad3iq25zh8b-nodejs-8.12.0/bin/node"
/nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4m537rp5vr3vwdvi324zzad3iq25zh8b-nodejs-8.12.0/bin/node"
/nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4m537rp5vr3vwdvi324zzad3iq25zh8b-nodejs-8.12.0/bin/node"
/nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1...
/nix/store/izh3dfjsy3zphch521abg2xabl5n6qlj-yarn-1.10.1
```

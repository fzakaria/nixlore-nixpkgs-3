From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Thu, 27 Sep 2018 17:53:20 +0000
Message-ID: <47405.c425184982@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425184982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=51578afb-c7cb-4a9d-a0b5-72ab2a9a2085)

Attempted: yarn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/libexec  /nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/bin
patching script interpreter paths in /nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1
/nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iihxydrz8wd8d1hvgjkabkxlg9xwdxd9-nodejs-8.11.4/bin/node"
/nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iihxydrz8wd8d1hvgjkabkxlg9xwdxd9-nodejs-8.11.4/bin/node"
/nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/iihxydrz8wd8d1hvgjkabkxlg9xwdxd9-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1...
/nix/store/dc0p6frf7g44kqbz3m06f52sdbxv9wmp-yarn-1.10.1
```

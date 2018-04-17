From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.5.1 -> 1.6.0
Date: Tue, 17 Apr 2018 01:50:41 +0000
Message-ID: <39034.c381803957@nixpkgs.nixlore.dev>
In-Reply-To: <39034@nixpkgs.nixlore.dev>
References: <39034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39034#issuecomment-381803957
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39034&attempt_id=8d418856-4092-4dd5-9cbc-e068c185e8c4)

Attempted: yarn

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/libexec  /nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/bin
patching script interpreter paths in /nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0
/nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
/nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
/nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/71rmmi2sq48ffnpqg80ilkv8xj2vkngi-nodejs-6.14.1/bin/node"
/nix/store/dq1ww3qsgx45pgxa9psbb1hzxi4v3hzy-yarn-1.6.0
```

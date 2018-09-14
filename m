From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 18:00:27 +0000
Message-ID: <46655.c421437943@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655#issuecomment-421437943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46655&attempt_id=bc6e7c07-dc0a-4fb8-b099-696f38cf6f62)

Attempted: codimd

Partial log (click to expand)
```
            + 2 hidden modules
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0/lib  /nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0/bin
patching script interpreter paths in /nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0
/nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0/bin/manage_users: interpreter directive changed from "/usr/bin/env node" to "/nix/store/4madjv9fh420frjsmimdbsgzxxq2xvx9-nodejs-6.14.4/bin/node"
checking for references to /build in /nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0...
/nix/store/1rx39c3k2kaz4zqjkxjb9yw54vvbzyia-codimd-1.2.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: init at 2.1.1
Date: Fri, 01 Jun 2018 21:18:53 +0000
Message-ID: <41287.c394011775@nixpkgs.nixlore.dev>
In-Reply-To: <41287@nixpkgs.nixlore.dev>
References: <41287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41287#issuecomment-394011775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41287&attempt_id=18e0a100-d071-4287-9ed8-ae4ab4eb4f9c)

Attempted: barrier

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1
shrinking /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1/bin/barrier
shrinking /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1/bin/barriers
shrinking /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1/bin/barrierc
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1/bin
patching script interpreter paths in /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1
checking for references to /build in /nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1...
postPatchMkspecs
/nix/store/priby9drvi3h6rvm0gmk1i560znlfcj4-barrier-2.1.1
```

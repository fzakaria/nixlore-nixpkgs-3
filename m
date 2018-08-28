From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Tue, 28 Aug 2018 14:18:59 +0000
Message-ID: <45708.c416602621@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-416602621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=3e3412b1-4769-4ce0-bf67-e366713ea44d)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7l8infq3fdwrm0lsik8gcddz0a2l20zr-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/7l8infq3fdwrm0lsik8gcddz0a2l20zr-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/7l8infq3fdwrm0lsik8gcddz0a2l20zr-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/fbvlzv5nsx5bkhh5zllwgw660ylj7f6q-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/fbvlzv5nsx5bkhh5zllwgw660ylj7f6q-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/fbvlzv5nsx5bkhh5zllwgw660ylj7f6q-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/lgfwrkngplijvxnfjw1qfv4rf1x1d440-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/lgfwrkngplijvxnfjw1qfv4rf1x1d440-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/lgfwrkngplijvxnfjw1qfv4rf1x1d440-boehm-gc-7.6.8-debug...
/nix/store/r44ccnzp91bgpr7w2ngpym9pg1aly78h-boehm-gc-7.6.8
```

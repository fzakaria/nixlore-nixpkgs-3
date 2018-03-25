From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Sun, 25 Mar 2018 23:20:23 +0000
Message-ID: <37807.c376012115@nixpkgs.nixlore.dev>
In-Reply-To: <37807@nixpkgs.nixlore.dev>
References: <37807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37807#issuecomment-376012115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37807&attempt_id=16635fd2-b6d7-4f54-9cee-f9656e1da1e7)

Attempted: libpipeline

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libpipeline-1.5.0.drv-0/libpipeline-1.5.0'
make[1]: Leaving directory '/private/tmp/nix-build-libpipeline-1.5.0.drv-0/libpipeline-1.5.0'
post-installation fixup
gzipping man pages under /nix/store/9s2xmgab6fspd86l1hn74wn8vflmzfp5-libpipeline-1.5.0/share/man/
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s2xmgab6fspd86l1hn74wn8vflmzfp5-libpipeline-1.5.0/lib
patching script interpreter paths in /nix/store/9s2xmgab6fspd86l1hn74wn8vflmzfp5-libpipeline-1.5.0
/nix/store/9s2xmgab6fspd86l1hn74wn8vflmzfp5-libpipeline-1.5.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 1.2 -> 1.3
Date: Wed, 11 Apr 2018 00:42:45 +0000
Message-ID: <38714.c380290691@nixpkgs.nixlore.dev>
In-Reply-To: <38714@nixpkgs.nixlore.dev>
References: <38714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38714#issuecomment-380290691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38714&attempt_id=1c251ffd-5626-406b-aabe-988619b35864)

Attempted: lr

Partial log (click to expand)
```
install -m0644 _lr /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3
shrinking /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3/bin/lr
gzipping man pages under /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3/bin
patching script interpreter paths in /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3
checking for references to /build in /nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3...
/nix/store/mxr6hxlz9irxpg5s3lplik1b2ag7rlqn-lr-1.3
```

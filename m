From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 12:22:59 +0000
Message-ID: <48560.c430216429@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430216429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=24056da2-1fe4-4856-ab93-e01e4195db66)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4c9ch15135sys3d7mjf2bw30pdqjz9rl-boehm-gc-8.0.0-dev
patching script interpreter paths in /nix/store/4c9ch15135sys3d7mjf2bw30pdqjz9rl-boehm-gc-8.0.0-dev
checking for references to /build in /nix/store/4c9ch15135sys3d7mjf2bw30pdqjz9rl-boehm-gc-8.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xagcrl20nfbkk5s7mw3b5i7w58ifraay-boehm-gc-8.0.0-doc
patching script interpreter paths in /nix/store/xagcrl20nfbkk5s7mw3b5i7w58ifraay-boehm-gc-8.0.0-doc
checking for references to /build in /nix/store/xagcrl20nfbkk5s7mw3b5i7w58ifraay-boehm-gc-8.0.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/d0q042fyws4m4skpqzg6fjqcwzv3k2fm-boehm-gc-8.0.0-debug
patching script interpreter paths in /nix/store/d0q042fyws4m4skpqzg6fjqcwzv3k2fm-boehm-gc-8.0.0-debug
checking for references to /build in /nix/store/d0q042fyws4m4skpqzg6fjqcwzv3k2fm-boehm-gc-8.0.0-debug...
/nix/store/mp8qsmknzr2alh0crp8ni4kd4xjy2dg8-boehm-gc-8.0.0
```

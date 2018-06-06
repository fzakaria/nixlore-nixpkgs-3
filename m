From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 13:06:22 +0000
Message-ID: <41550.c395061422@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-395061422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=da198bbe-08e8-425c-bf8e-7f01a4673a94)

Attempted: libedit

Partial log (click to expand)
```
gzipping man pages under /nix/store/lj5gdjzjqjfbh2mhyxkyjx8885gl3jcz-libedit-20180525-3.1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lj5gdjzjqjfbh2mhyxkyjx8885gl3jcz-libedit-20180525-3.1/lib
patching script interpreter paths in /nix/store/lj5gdjzjqjfbh2mhyxkyjx8885gl3jcz-libedit-20180525-3.1
checking for references to /build in /nix/store/lj5gdjzjqjfbh2mhyxkyjx8885gl3jcz-libedit-20180525-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/80v1hgz8qip8bi4pvcsmn35k64rpcgqd-libedit-20180525-3.1-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80v1hgz8qip8bi4pvcsmn35k64rpcgqd-libedit-20180525-3.1-dev/lib
patching script interpreter paths in /nix/store/80v1hgz8qip8bi4pvcsmn35k64rpcgqd-libedit-20180525-3.1-dev
checking for references to /build in /nix/store/80v1hgz8qip8bi4pvcsmn35k64rpcgqd-libedit-20180525-3.1-dev...
```

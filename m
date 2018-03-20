From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.2 -> 1.0.3
Date: Tue, 20 Mar 2018 20:36:59 +0000
Message-ID: <37487.c374747807@nixpkgs.nixlore.dev>
In-Reply-To: <37487@nixpkgs.nixlore.dev>
References: <37487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37487#issuecomment-374747807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37487&attempt_id=f5214f4c-3d6f-45dc-9a63-4ac3fbce29a8)

Attempted: rpcbind

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4
shrinking /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4/bin/rpcinfo
shrinking /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4/bin/rpcbind
gzipping man pages under /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4/bin
patching script interpreter paths in /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4
checking for references to /build in /nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4...
/nix/store/wdfnhn27xx9y3nhk5dcs4jn7xz7bld4l-rpcbind-0.2.4
```

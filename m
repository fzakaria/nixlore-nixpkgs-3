From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.18 -> 2.19
Date: Wed, 22 Aug 2018 10:32:41 +0000
Message-ID: <45193.c414987955@nixpkgs.nixlore.dev>
In-Reply-To: <45193@nixpkgs.nixlore.dev>
References: <45193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45193#issuecomment-414987955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45193&attempt_id=a5a2da69-83fd-46d0-8780-27da5488f054)

Attempted: udisks2

Partial log (click to expand)
```
checking for references to /build in /nix/store/6m3jdq449rgvgydh9d1xm74znmmnjkhq-udisks-2.7.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/5klwli01ninlj52ns39ksln49yl1qj2j-udisks-2.7.7-dev
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/5klwli01ninlj52ns39ksln49yl1qj2j-udisks-2.7.7-dev/lib
patching script interpreter paths in /nix/store/5klwli01ninlj52ns39ksln49yl1qj2j-udisks-2.7.7-dev
checking for references to /build in /nix/store/5klwli01ninlj52ns39ksln49yl1qj2j-udisks-2.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mcpgxxdiibv907xpwq4xs17ny9x65iwb-udisks-2.7.7-devdoc
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mcpgxxdiibv907xpwq4xs17ny9x65iwb-udisks-2.7.7-devdoc
checking for references to /build in /nix/store/mcpgxxdiibv907xpwq4xs17ny9x65iwb-udisks-2.7.7-devdoc...
```

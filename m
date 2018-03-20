From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.27 -> 1.28
Date: Tue, 20 Mar 2018 18:25:22 +0000
Message-ID: <37475.c374706449@nixpkgs.nixlore.dev>
In-Reply-To: <37475@nixpkgs.nixlore.dev>
References: <37475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37475#issuecomment-374706449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37475&attempt_id=58d10b88-399b-4011-94e7-a27f7f133d7c)

Attempted: libgpgerror

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/76fp9d96b5sz3807af6q630ca2vzq9ag-libgpg-error-1.28-dev/bin
patching script interpreter paths in /nix/store/76fp9d96b5sz3807af6q630ca2vzq9ag-libgpg-error-1.28-dev
/nix/store/76fp9d96b5sz3807af6q630ca2vzq9ag-libgpg-error-1.28-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/76fp9d96b5sz3807af6q630ca2vzq9ag-libgpg-error-1.28-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-libgpg-error-1.28.drv-0 in /nix/store/76fp9d96b5sz3807af6q630ca2vzq9ag-libgpg-error-1.28-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2nxk1igfb8msn68bnpbcv2mpvw2qmw4h-libgpg-error-1.28-info
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2nxk1igfb8msn68bnpbcv2mpvw2qmw4h-libgpg-error-1.28-info
checking for references to /tmp/nix-build-libgpg-error-1.28.drv-0 in /nix/store/2nxk1igfb8msn68bnpbcv2mpvw2qmw4h-libgpg-error-1.28-info...
```

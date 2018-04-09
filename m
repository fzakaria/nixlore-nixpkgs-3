From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 00:08:26 +0000
Message-ID: <38624.c379593963@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379593963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=b1e694d4-d88a-4ec5-871e-d0fb3e6f4e52)

Attempted: antlr, pbzx, xcbuild

Partial log (click to expand)
```
checking for references to /tmp/nix-build-pbzx-1.0.2.drv-0 in /nix/store/rxgb0ci2f86sz0ymvx9572k84vwnjkf9-pbzx-1.0.2...
building path(s) ‘/nix/store/6m62s8qxkic44d9312ymgvym820fvjmm-MacOSX.platform’
building path(s) ‘/nix/store/20q5npx4zchlm4znzmlr86n3c3zkhbkf-xcbuild-wrapper-0.1.2-pre’
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/20q5npx4zchlm4znzmlr86n3c3zkhbkf-xcbuild-wrapper-0.1.2-pre
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/20q5npx4zchlm4znzmlr86n3c3zkhbkf-xcbuild-wrapper-0.1.2-pre/bin
patching script interpreter paths in /nix/store/20q5npx4zchlm4znzmlr86n3c3zkhbkf-xcbuild-wrapper-0.1.2-pre
checking for references to /tmp/nix-build-xcbuild-wrapper-0.1.2-pre.drv-0 in /nix/store/20q5npx4zchlm4znzmlr86n3c3zkhbkf-xcbuild-wrapper-0.1.2-pre...
```

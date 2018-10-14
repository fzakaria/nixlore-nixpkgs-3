From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.1.1 -> 3.1.2
Date: Sun, 14 Oct 2018 11:09:48 +0000
Message-ID: <48388.c429617629@nixpkgs.nixlore.dev>
In-Reply-To: <48388@nixpkgs.nixlore.dev>
References: <48388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48388#issuecomment-429617629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48388&attempt_id=d61a487c-494d-4d49-a180-d80de8e791f8)

Attempted: ne

Partial log (click to expand)
```
install-info --dir-file=/nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2/share/info/dir /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2/share/info/ne.info.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2
shrinking /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2/bin/ne
gzipping man pages under /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2/bin
patching script interpreter paths in /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2
checking for references to /build in /nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2...
/nix/store/qva3c4x4cngm553pdm3kcxrl85sarmaj-ne-3.1.2
```

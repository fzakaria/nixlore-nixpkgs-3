From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Fri, 23 Nov 2018 08:14:29 +0000
Message-ID: <50652.c441176343@nixpkgs.nixlore.dev>
In-Reply-To: <50652@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#issuecomment-441176343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50652&attempt_id=5a96fa92-c5ad-4a68-a968-50be9dd43165)

Attempted: libxkbcommon_7

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c9kb653ig3fswx7hdxmbp5n7qpfy56xv-libxkbcommon-0.7.2/lib
patching script interpreter paths in /nix/store/c9kb653ig3fswx7hdxmbp5n7qpfy56xv-libxkbcommon-0.7.2
checking for references to /build in /nix/store/c9kb653ig3fswx7hdxmbp5n7qpfy56xv-libxkbcommon-0.7.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/cn1zddbbfdkmkzh15w219qrs7zyrs5sd-libxkbcommon-0.7.2-dev
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cn1zddbbfdkmkzh15w219qrs7zyrs5sd-libxkbcommon-0.7.2-dev/lib
patching script interpreter paths in /nix/store/cn1zddbbfdkmkzh15w219qrs7zyrs5sd-libxkbcommon-0.7.2-dev
checking for references to /build in /nix/store/cn1zddbbfdkmkzh15w219qrs7zyrs5sd-libxkbcommon-0.7.2-dev...
/nix/store/c9kb653ig3fswx7hdxmbp5n7qpfy56xv-libxkbcommon-0.7.2
```

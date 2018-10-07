From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 3.0 -> 3.1
Date: Sun, 07 Oct 2018 03:49:24 +0000
Message-ID: <47991.c427623608@nixpkgs.nixlore.dev>
In-Reply-To: <47991@nixpkgs.nixlore.dev>
References: <47991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47991#issuecomment-427623608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47991&attempt_id=8b78ef96-20c7-4046-a895-371d4cac1838)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/7fh0m5rvq309z855b6c2kcibb4ch2gh1-nano-3.1/bin/nano
gzipping man pages under /nix/store/7fh0m5rvq309z855b6c2kcibb4ch2gh1-nano-3.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fh0m5rvq309z855b6c2kcibb4ch2gh1-nano-3.1/bin
patching script interpreter paths in /nix/store/7fh0m5rvq309z855b6c2kcibb4ch2gh1-nano-3.1
checking for references to /build in /nix/store/7fh0m5rvq309z855b6c2kcibb4ch2gh1-nano-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/hvypwpbqv4d8a6pr1jficsn596m76nab-nano-3.1-info
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hvypwpbqv4d8a6pr1jficsn596m76nab-nano-3.1-info
checking for references to /build in /nix/store/hvypwpbqv4d8a6pr1jficsn596m76nab-nano-3.1-info...
```

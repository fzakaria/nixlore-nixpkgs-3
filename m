From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 19:19:20 +0000
Message-ID: <51263.c443310181@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443310181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=00f49df5-9326-4082-b81d-696df149c15e)

Attempted: gsignond, libsignon-glib

Partial log (click to expand)
```
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hr44mqyqmijjdfynkcl4qsvdk7p23i8f-gsignond-1.2.0-dev/lib
patching script interpreter paths in /nix/store/hr44mqyqmijjdfynkcl4qsvdk7p23i8f-gsignond-1.2.0-dev
checking for references to /build/ in /nix/store/hr44mqyqmijjdfynkcl4qsvdk7p23i8f-gsignond-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1n7m92di9jj0izpasdy2pa4ynv7wk1wm-gsignond-1.2.0-devdoc
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1n7m92di9jj0izpasdy2pa4ynv7wk1wm-gsignond-1.2.0-devdoc
checking for references to /build/ in /nix/store/1n7m92di9jj0izpasdy2pa4ynv7wk1wm-gsignond-1.2.0-devdoc...
/nix/store/06qdxyj3fcq3wyhgqf03ba6cn5fqkaq9-gsignond-1.2.0
/nix/store/h5cqs7d6zahsp2714xm04ld60xlhn3wn-libsignon-glib-2.1
```

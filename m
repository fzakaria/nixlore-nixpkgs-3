From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.1 -> 1.12.2
Date: Wed, 24 Oct 2018 12:29:37 +0000
Message-ID: <49002.c432635291@nixpkgs.nixlore.dev>
In-Reply-To: <49002@nixpkgs.nixlore.dev>
References: <49002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49002#issuecomment-432635291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49002&attempt_id=4949514e-84d2-4cc0-8cb9-d6b5b8051934)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wphql70npg4m2pfikq7a6941s7drdjy1-libinput-1.12.2/lib
patching script interpreter paths in /nix/store/wphql70npg4m2pfikq7a6941s7drdjy1-libinput-1.12.2
checking for references to /build in /nix/store/wphql70npg4m2pfikq7a6941s7drdjy1-libinput-1.12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/m6qz6v3mg4waim1mz6bd4x3h37ziy8rh-libinput-1.12.2-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6qz6v3mg4waim1mz6bd4x3h37ziy8rh-libinput-1.12.2-dev/lib
patching script interpreter paths in /nix/store/m6qz6v3mg4waim1mz6bd4x3h37ziy8rh-libinput-1.12.2-dev
checking for references to /build in /nix/store/m6qz6v3mg4waim1mz6bd4x3h37ziy8rh-libinput-1.12.2-dev...
/nix/store/di6fscp8lhdwln4z0mwa7b6wd3pffm5g-libinput-1.12.2-bin
```

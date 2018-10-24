From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Wed, 24 Oct 2018 19:39:28 +0000
Message-ID: <49074.c432800196@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432800196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49074&attempt_id=0d599c85-09bf-4fd7-b88a-2079facd6252)

Attempted: veracrypt

Partial log (click to expand)
```
                            ^~~~~~~~
Linking veracrypt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i3vcsyi7vk1ypnly6ldiz84k1gzvri6l-veracrypt-1.23
shrinking /nix/store/i3vcsyi7vk1ypnly6ldiz84k1gzvri6l-veracrypt-1.23/bin/veracrypt
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i3vcsyi7vk1ypnly6ldiz84k1gzvri6l-veracrypt-1.23/bin
patching script interpreter paths in /nix/store/i3vcsyi7vk1ypnly6ldiz84k1gzvri6l-veracrypt-1.23
checking for references to /build in /nix/store/i3vcsyi7vk1ypnly6ldiz84k1gzvri6l-veracrypt-1.23...
```

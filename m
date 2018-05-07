From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.7 -> 1.8
Date: Mon, 07 May 2018 08:35:30 +0000
Message-ID: <40083.c386997703@nixpkgs.nixlore.dev>
In-Reply-To: <40083@nixpkgs.nixlore.dev>
References: <40083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40083#issuecomment-386997703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40083&attempt_id=5f6b9f58-0e22-4e15-b87b-04cd13b381bf)

Attempted: nnn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8
shrinking /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8/bin/nnn
gzipping man pages under /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8/bin
patching script interpreter paths in /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8
/nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8...
/nix/store/p3y9saalqrbdvhxwz9q1ikkihqz0jdyh-nnn-1.8
```

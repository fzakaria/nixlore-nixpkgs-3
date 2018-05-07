From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.3 -> 2.6.4
Date: Mon, 07 May 2018 09:23:43 +0000
Message-ID: <40092.c387009611@nixpkgs.nixlore.dev>
In-Reply-To: <40092@nixpkgs.nixlore.dev>
References: <40092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40092#issuecomment-387009611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40092&attempt_id=85d53165-d86d-4e38-9d59-2066e1eab10a)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4/bin
patching script interpreter paths in /nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4
/nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4...
/nix/store/334mpck7fhi0ljwzyaxinglfxj6is898-lynis-2.6.4
```

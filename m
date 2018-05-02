From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqsh: Fix darwin build
Date: Wed, 02 May 2018 22:36:47 +0000
Message-ID: <39883.c386142809@nixpkgs.nixlore.dev>
In-Reply-To: <39883@nixpkgs.nixlore.dev>
References: <39883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39883#issuecomment-386142809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39883&attempt_id=2dc451df-e543-4987-b850-403601965def)

Attempted: sqsh

Partial log (click to expand)
```
r - tsql.yy.o
make[1]: Leaving directory '/private/tmp/nix-build-sqsh-2.5.16.1.drv-0/sqsh-2.5/src/sqsh_parser'
make[1]: Entering directory '/private/tmp/nix-build-sqsh-2.5.16.1.drv-0/sqsh-2.5/src'
make[1]: 'sqsh' is up to date.
make[1]: Leaving directory '/private/tmp/nix-build-sqsh-2.5.16.1.drv-0/sqsh-2.5/src'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dsadcl0nz9f62vdpisjkmsbmzr697841-sqsh-2.5.16.1/bin
patching script interpreter paths in /nix/store/dsadcl0nz9f62vdpisjkmsbmzr697841-sqsh-2.5.16.1
/nix/store/dsadcl0nz9f62vdpisjkmsbmzr697841-sqsh-2.5.16.1
```

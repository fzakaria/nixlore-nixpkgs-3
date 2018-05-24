From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Thu, 24 May 2018 19:24:02 +0000
Message-ID: <41042.c391830341@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-391830341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41042&attempt_id=a68ca095-fd82-498b-aa64-82261e3e895b)

Attempted: binutils

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bi40pdmac0ixg18zlp5zw8l9n0rm4i94-binutils-wrapper-2.30
checking for references to /build in /nix/store/bi40pdmac0ixg18zlp5zw8l9n0rm4i94-binutils-wrapper-2.30...
Using dynamic linker: '/nix/store/gyxzyn687xndb21wzjd2ckdlq4gw58kb-glibc-2.27/lib/ld-linux-aarch64.so.1'
/nix/store/bi40pdmac0ixg18zlp5zw8l9n0rm4i94-binutils-wrapper-2.30
```

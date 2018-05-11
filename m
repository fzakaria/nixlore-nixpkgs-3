From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.63.0 -> 0.64.0
Date: Fri, 11 May 2018 09:15:10 +0000
Message-ID: <40327.c388309051@nixpkgs.nixlore.dev>
In-Reply-To: <40327@nixpkgs.nixlore.dev>
References: <40327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40327#issuecomment-388309051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40327&attempt_id=2a760650-c668-4460-b657-92815e5e748f)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4dl8in01cs595mal1iahak3ls7bfnvcr-poppler-utils-0.64.0/lib  /nix/store/4dl8in01cs595mal1iahak3ls7bfnvcr-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/4dl8in01cs595mal1iahak3ls7bfnvcr-poppler-utils-0.64.0
checking for references to /build in /nix/store/4dl8in01cs595mal1iahak3ls7bfnvcr-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/kgaja87f9arxdanxj2jzzsgi29nz7vj8-poppler-utils-0.64.0-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgaja87f9arxdanxj2jzzsgi29nz7vj8-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/kgaja87f9arxdanxj2jzzsgi29nz7vj8-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/kgaja87f9arxdanxj2jzzsgi29nz7vj8-poppler-utils-0.64.0-dev...
/nix/store/4dl8in01cs595mal1iahak3ls7bfnvcr-poppler-utils-0.64.0
```

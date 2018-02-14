From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-outline: init at 2017-08-04
Date: Wed, 14 Feb 2018 07:47:36 +0000
Message-ID: <33428.c365522371@nixpkgs.nixlore.dev>
In-Reply-To: <33428@nixpkgs.nixlore.dev>
References: <33428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33428#issuecomment-365522371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33428&attempt_id=1cfbf06c-6c8c-47e1-93ef-36674549acb1)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqr47kfl1dxr4bpj1c71ldgfn6ga6335-go-outline-unstable-2017-08-04-bin/bin
patching script interpreter paths in /nix/store/hqr47kfl1dxr4bpj1c71ldgfn6ga6335-go-outline-unstable-2017-08-04-bin
checking for references to /build in /nix/store/hqr47kfl1dxr4bpj1c71ldgfn6ga6335-go-outline-unstable-2017-08-04-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/023zay2ic3xxcy7wg0j45wppiw743lbh-go-outline-unstable-2017-08-04
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/023zay2ic3xxcy7wg0j45wppiw743lbh-go-outline-unstable-2017-08-04
checking for references to /build in /nix/store/023zay2ic3xxcy7wg0j45wppiw743lbh-go-outline-unstable-2017-08-04...
/nix/store/hqr47kfl1dxr4bpj1c71ldgfn6ga6335-go-outline-unstable-2017-08-04-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: provide the compiled version
Date: Thu, 04 Oct 2018 14:26:26 +0000
Message-ID: <47867.c427039453@nixpkgs.nixlore.dev>
In-Reply-To: <47867@nixpkgs.nixlore.dev>
References: <47867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47867#issuecomment-427039453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47867&attempt_id=7581db3d-f81a-45f1-8817-9d51af0ebeb9)

Attempted: elvish

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin
shrinking /nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin/bin/elvish
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin/bin
patching script interpreter paths in /nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin
checking for references to /build in /nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/hr6grg701h3gwbnq2knrn05m6zgprfq4-elvish-0.12-bin
```

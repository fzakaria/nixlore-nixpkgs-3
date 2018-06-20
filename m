From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: 2.15.1 -> 2.17.0
Date: Wed, 20 Jun 2018 06:26:55 +0000
Message-ID: <42292.c398638338@nixpkgs.nixlore.dev>
In-Reply-To: <42292@nixpkgs.nixlore.dev>
References: <42292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42292#issuecomment-398638338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42292&attempt_id=b7bfede8-5e4b-4d73-97bc-e4c18d685e72)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ppf061f948aklxh8pxgsvxlbv69442d-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/6ppf061f948aklxh8pxgsvxlbv69442d-direnv-2.17.0-bin
checking for references to /build in /nix/store/6ppf061f948aklxh8pxgsvxlbv69442d-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/6njaslbwxj28g3gkadf0i1x8p9j8wabv-direnv-2.17.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6njaslbwxj28g3gkadf0i1x8p9j8wabv-direnv-2.17.0
checking for references to /build in /nix/store/6njaslbwxj28g3gkadf0i1x8p9j8wabv-direnv-2.17.0...
/nix/store/6ppf061f948aklxh8pxgsvxlbv69442d-direnv-2.17.0-bin
```

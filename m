From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.1.1 -> 1.1.2
Date: Wed, 21 Nov 2018 09:57:45 +0000
Message-ID: <50700.c440604327@nixpkgs.nixlore.dev>
In-Reply-To: <50700@nixpkgs.nixlore.dev>
References: <50700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50700#issuecomment-440604327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50700&attempt_id=3d7e4429-ff13-4c5f-87fc-c0f1f509634f)

Attempted: libnftnl

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnftnl-1.1.2'
make[1]: Leaving directory '/build/libnftnl-1.1.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2
shrinking /nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2/lib/libnftnl.so.11.0.0
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2/lib
patching script interpreter paths in /nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2
checking for references to /build/ in /nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2...
/nix/store/2apzaw473gys48ma34jhlgrjsfnbwhl8-libnftnl-1.1.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180118 -> 0.0.20180202
Date: Mon, 05 Feb 2018 12:53:48 +0000
Message-ID: <34621.c363076225@nixpkgs.nixlore.dev>
In-Reply-To: <34621@nixpkgs.nixlore.dev>
References: <34621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34621#issuecomment-363076225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34621&attempt_id=452750ba-6b19-4f8e-aa12-7a6992b28f69)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kjz8djrzljcjq7vdks9yj55mk5ff4i1h-wireguard-0.0.20180202
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjz8djrzljcjq7vdks9yj55mk5ff4i1h-wireguard-0.0.20180202/lib
patching script interpreter paths in /nix/store/kjz8djrzljcjq7vdks9yj55mk5ff4i1h-wireguard-0.0.20180202
checking for references to /build in /nix/store/kjz8djrzljcjq7vdks9yj55mk5ff4i1h-wireguard-0.0.20180202...
/nix/store/kjz8djrzljcjq7vdks9yj55mk5ff4i1h-wireguard-0.0.20180202
/nix/store/mjhxz0hl0bpl3dnnp21f14jyxq84a54f-wireguard-0.0.20180202
/nix/store/5imc1b20y2vpcgiadw4n6plafg71b22f-wireguard-0.0.20180202
/nix/store/mjhxz0hl0bpl3dnnp21f14jyxq84a54f-wireguard-0.0.20180202
/nix/store/5vm3p11azpfc9zh74d6i09zrkmb6ikj5-wireguard-0.0.20180202
```

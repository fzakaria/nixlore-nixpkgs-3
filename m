From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 09:34:41 +0000
Message-ID: <43332.c404107381@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404107381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=73cd2f66-dc4e-4f8b-93b7-d67d22f0cba3)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/ywf6c3pfhrvvgwsdcfkhrcab3vz0c788-libndctl-61.2-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ywf6c3pfhrvvgwsdcfkhrcab3vz0c788-libndctl-61.2-man
checking for references to /build in /nix/store/ywf6c3pfhrvvgwsdcfkhrcab3vz0c788-libndctl-61.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/p2a4anamdfh5rymjzgndvs0lyiq38l6m-libndctl-61.2-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2a4anamdfh5rymjzgndvs0lyiq38l6m-libndctl-61.2-dev/lib
patching script interpreter paths in /nix/store/p2a4anamdfh5rymjzgndvs0lyiq38l6m-libndctl-61.2-dev
checking for references to /build in /nix/store/p2a4anamdfh5rymjzgndvs0lyiq38l6m-libndctl-61.2-dev...
/nix/store/zphm9a03gcsgxarza0j1mzdcjrgsr401-libndctl-61.2
```

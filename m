From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.1 -> 1.7.2
Date: Wed, 13 Jun 2018 17:26:13 +0000
Message-ID: <41933.c397019590@nixpkgs.nixlore.dev>
In-Reply-To: <41933@nixpkgs.nixlore.dev>
References: <41933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41933#issuecomment-397019590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41933&attempt_id=cd547e24-5541-4a23-807a-9852fb52061d)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f46y5k0f1lgnin8h7paayfdscsjprw9l-unbound-1.7.2-lib/lib
patching script interpreter paths in /nix/store/f46y5k0f1lgnin8h7paayfdscsjprw9l-unbound-1.7.2-lib
checking for references to /build in /nix/store/f46y5k0f1lgnin8h7paayfdscsjprw9l-unbound-1.7.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/bs41qz8yrdyqmnrpsj3gyd6zl4qn934y-unbound-1.7.2-man
gzipping man pages under /nix/store/bs41qz8yrdyqmnrpsj3gyd6zl4qn934y-unbound-1.7.2-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bs41qz8yrdyqmnrpsj3gyd6zl4qn934y-unbound-1.7.2-man
checking for references to /build in /nix/store/bs41qz8yrdyqmnrpsj3gyd6zl4qn934y-unbound-1.7.2-man...
/nix/store/s6c1rbhj34i78wfz7ww232asmanjzn49-unbound-1.7.2
```

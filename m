From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Mon, 09 Jul 2018 23:42:15 +0000
Message-ID: <43268.c403653476@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-403653476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43268&attempt_id=e50d6a55-771c-4237-bc81-ce74055e5266)

Attempted: gnome2.GConf

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p97chi37gjs7plb4jpgvvcp7nwfg577l-gconf-3.2.6-dev/lib
patching script interpreter paths in /nix/store/p97chi37gjs7plb4jpgvvcp7nwfg577l-gconf-3.2.6-dev
checking for references to /build in /nix/store/p97chi37gjs7plb4jpgvvcp7nwfg577l-gconf-3.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/q5dn0avl7cl51a0bl0lb9001vzj0ydbr-gconf-3.2.6-man
gzipping man pages under /nix/store/q5dn0avl7cl51a0bl0lb9001vzj0ydbr-gconf-3.2.6-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q5dn0avl7cl51a0bl0lb9001vzj0ydbr-gconf-3.2.6-man
checking for references to /build in /nix/store/q5dn0avl7cl51a0bl0lb9001vzj0ydbr-gconf-3.2.6-man...
/nix/store/idlz8xfsfx5y5hxkpydvx8vkb74nv5a3-gconf-3.2.6
```

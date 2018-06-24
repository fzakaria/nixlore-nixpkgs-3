From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.0.3 -> 3.0.4
Date: Sun, 24 Jun 2018 08:54:12 +0000
Message-ID: <42507.c399740389@nixpkgs.nixlore.dev>
In-Reply-To: <42507@nixpkgs.nixlore.dev>
References: <42507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42507#issuecomment-399740389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42507&attempt_id=b9d76046-8a88-4670-878c-bc04f32533c5)

Attempted: godot

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k3a1yy777j9842gr5fqbdgc8yjcprkfs-godot-3.0.4-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k3a1yy777j9842gr5fqbdgc8yjcprkfs-godot-3.0.4-dev
checking for references to /build in /nix/store/k3a1yy777j9842gr5fqbdgc8yjcprkfs-godot-3.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5fa4mxm0q2az394pgmg80ijmnzajksqs-godot-3.0.4-man
gzipping man pages under /nix/store/5fa4mxm0q2az394pgmg80ijmnzajksqs-godot-3.0.4-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5fa4mxm0q2az394pgmg80ijmnzajksqs-godot-3.0.4-man
checking for references to /build in /nix/store/5fa4mxm0q2az394pgmg80ijmnzajksqs-godot-3.0.4-man...
/nix/store/wavl2nim76s48xwjpq95wsxgsxvrb4sn-godot-3.0.4
```

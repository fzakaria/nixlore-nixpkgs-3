From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: 7.2 -> 8.1 (libxc 3.0.1 -> 4.2.3)
Date: Fri, 13 Jul 2018 22:29:16 +0000
Message-ID: <43484.c404969596@nixpkgs.nixlore.dev>
In-Reply-To: <43484@nixpkgs.nixlore.dev>
References: <43484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43484#issuecomment-404969596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43484&attempt_id=9688ea83-1978-468e-85bb-69c486107911)

Attempted: libxc, octopus

Partial log (click to expand)
```
shrinking /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1/bin/oct-local_multipoles
shrinking /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1/bin/oct-propagation_spectrum
shrinking /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1/bin/oct-xyz-anim
gzipping man pages under /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1/bin
patching script interpreter paths in /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1
checking for references to /build in /nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1...
/nix/store/5bhlyqj43l8z9imh26cl3rjgnng4k1h4-libxc-4.2.3
/nix/store/5qb6z8fsjsh5kzm7jbrhyk6bmvl7zmvx-octopus-8.1
```

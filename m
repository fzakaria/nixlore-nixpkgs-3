From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.0.2 -> 2.0.3
Date: Sun, 24 Jun 2018 09:25:39 +0000
Message-ID: <42515.c399742460@nixpkgs.nixlore.dev>
In-Reply-To: <42515@nixpkgs.nixlore.dev>
References: <42515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42515#issuecomment-399742460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42515&attempt_id=fdcb1880-9d90-44bd-9edf-f390a3ecaed2)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/sbin/integritysetup
shrinking /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/sbin/cryptsetup
shrinking /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/sbin/cryptsetup-reencrypt
gzipping man pages under /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/lib  /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/sbin
patching script interpreter paths in /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3
checking for references to /build in /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3...
moving /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/sbin/* to /nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3/bin
/nix/store/70z2r0mpn4wqxqbdfpmirab79ayfyj26-cryptsetup-2.0.3
```

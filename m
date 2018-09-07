From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Fri, 07 Sep 2018 23:04:27 +0000
Message-ID: <46346.c419588840@nixpkgs.nixlore.dev>
In-Reply-To: <46346@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#issuecomment-419588840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46346&attempt_id=237e1723-52b1-4bee-a156-881d5b10ab89)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n3mg7jnlcfxhlf9am08yv2hwkjasqdsn-cryptsetup-2.0.4-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n3mg7jnlcfxhlf9am08yv2hwkjasqdsn-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/n3mg7jnlcfxhlf9am08yv2hwkjasqdsn-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/n3mg7jnlcfxhlf9am08yv2hwkjasqdsn-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5h11lq28z0yp58l35gravnwzqdnmr738-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/5h11lq28z0yp58l35gravnwzqdnmr738-cryptsetup-2.0.4-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5h11lq28z0yp58l35gravnwzqdnmr738-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/5h11lq28z0yp58l35gravnwzqdnmr738-cryptsetup-2.0.4-man...
```

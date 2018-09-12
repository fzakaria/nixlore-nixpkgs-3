From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: 0.5.3 -> 0.8.0
Date: Wed, 12 Sep 2018 06:35:11 +0000
Message-ID: <46557.c420529021@nixpkgs.nixlore.dev>
In-Reply-To: <46557@nixpkgs.nixlore.dev>
References: <46557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46557#issuecomment-420529021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46557&attempt_id=24adab15-c04f-4762-9e2d-5af433e5c1c1)

Attempted: vaultenv

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2wxxgpdqpndyg347r04qz4kzv54wn9g-vaultenv-0.8.0/lib  /nix/store/s2wxxgpdqpndyg347r04qz4kzv54wn9g-vaultenv-0.8.0/bin
patching script interpreter paths in /nix/store/s2wxxgpdqpndyg347r04qz4kzv54wn9g-vaultenv-0.8.0
checking for references to /build in /nix/store/s2wxxgpdqpndyg347r04qz4kzv54wn9g-vaultenv-0.8.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/8lgk1qb20xj1fs0i4i2lf44b1qi77q8z-vaultenv-0.8.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8lgk1qb20xj1fs0i4i2lf44b1qi77q8z-vaultenv-0.8.0-doc
checking for references to /build in /nix/store/8lgk1qb20xj1fs0i4i2lf44b1qi77q8z-vaultenv-0.8.0-doc...
/nix/store/s2wxxgpdqpndyg347r04qz4kzv54wn9g-vaultenv-0.8.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Fri, 12 Oct 2018 12:56:58 +0000
Message-ID: <43865.c429316189@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-429316189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43865&attempt_id=e00508d2-fe2d-4752-abe8-72999981e36b)

Attempted: futhark

Partial log (click to expand)
```
shrinking /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/bin/futhark-dataset
shrinking /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/bin/.futhark-c-wrapped
shrinking /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/bin/futhark-py
shrinking /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/bin/futhark-doc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/lib  /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2/bin
patching script interpreter paths in /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2
checking for references to /build in /nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2...
wrong ELF type
/nix/store/hfisnq5n4kwaajdksm8jlacwkij5riz9-futhark-0.6.2
```

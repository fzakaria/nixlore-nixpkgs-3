From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.8 -> 2.7.0
Date: Wed, 08 Aug 2018 21:39:41 +0000
Message-ID: <44765.c411561257@nixpkgs.nixlore.dev>
In-Reply-To: <44765@nixpkgs.nixlore.dev>
References: <44765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44765#issuecomment-411561257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44765&attempt_id=b129bc88-f124-4975-b265-4c4c4b6d0932)

Attempted: knot-dns

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngzkri0q0mhwkc7jlvhd52939zwj8a8y-knot-dns-2.7.0/lib
patching script interpreter paths in /nix/store/ngzkri0q0mhwkc7jlvhd52939zwj8a8y-knot-dns-2.7.0
checking for references to /build in /nix/store/ngzkri0q0mhwkc7jlvhd52939zwj8a8y-knot-dns-2.7.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vazaspbkf76z9fs6wlmwpkiymx7vh12i-knot-dns-2.7.0-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vazaspbkf76z9fs6wlmwpkiymx7vh12i-knot-dns-2.7.0-dev/lib
patching script interpreter paths in /nix/store/vazaspbkf76z9fs6wlmwpkiymx7vh12i-knot-dns-2.7.0-dev
checking for references to /build in /nix/store/vazaspbkf76z9fs6wlmwpkiymx7vh12i-knot-dns-2.7.0-dev...
/nix/store/gnzrpqmv0n5jvlf8wjx7l5bdg9fh6dlz-knot-dns-2.7.0-bin
```

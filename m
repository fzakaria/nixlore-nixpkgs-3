From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.6 -> 2.7
Date: Wed, 03 Oct 2018 20:52:15 +0000
Message-ID: <47806.c426798176@nixpkgs.nixlore.dev>
In-Reply-To: <47806@nixpkgs.nixlore.dev>
References: <47806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47806#issuecomment-426798176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47806&attempt_id=04e788d0-b21f-4e62-9e14-d28a0765fe54)

Attempted: dico

Partial log (click to expand)
```
shrinking /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib/dico/metaphone2.so
shrinking /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib/dico/gcide.so
shrinking /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib/dico/dictorg.so
shrinking /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib/dico/echo.so
shrinking /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib/libdico.so.2.0.0
gzipping man pages under /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/lib  /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/libexec  /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7/bin
patching script interpreter paths in /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7
checking for references to /build in /nix/store/8s8grkwmlpx4yrnks9lvf1h7x87akq6i-dico-2.7...
```

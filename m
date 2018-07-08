From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: 4.2.13 -> 4.2.14
Date: Sun, 08 Jul 2018 08:36:22 +0000
Message-ID: <43198.c403272178@nixpkgs.nixlore.dev>
In-Reply-To: <43198@nixpkgs.nixlore.dev>
References: <43198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43198#issuecomment-403272178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43198&attempt_id=d7d60bb5-f488-4d25-b973-605ba19efce6)

Attempted: hdf4

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/a4qr7fgx5fwvx3sr3rdgfz1ss3r4jn8n-hdf-4.2.14-dev
checking for references to /build in /nix/store/a4qr7fgx5fwvx3sr3rdgfz1ss3r4jn8n-hdf-4.2.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14
shrinking /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14/lib/libmfhdf.so.4.2.14
shrinking /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14/lib/libhdf.so.4.2.14
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14
checking for references to /build in /nix/store/xbf1dr70rf5mfmvzy0mv0xk9rr3pszvk-hdf-4.2.14...
/nix/store/f243368z016v0mwcx99gs6zc49nxyg55-hdf-4.2.14-bin
```

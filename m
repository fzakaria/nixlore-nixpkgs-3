From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 07:14:29 +0000
Message-ID: <36960.c372925965@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372925965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=b2b7fb68-3fef-40db-a88a-55f644b6ce7e)

Attempted: atk

Partial log (click to expand)
```
shrinking /nix/store/iqlrdgd69zajnvzq0csmkw6szm0x7a4g-atk-2.28.1/lib/libatk-1.0.so.0.22810.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqlrdgd69zajnvzq0csmkw6szm0x7a4g-atk-2.28.1/lib 
patching script interpreter paths in /nix/store/iqlrdgd69zajnvzq0csmkw6szm0x7a4g-atk-2.28.1
checking for references to /tmp/nix-build-atk-2.28.1.drv-0 in /nix/store/iqlrdgd69zajnvzq0csmkw6szm0x7a4g-atk-2.28.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/ii8b1lzj1q7bm5x9cwz00bk17aalnc4x-atk-2.28.1-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ii8b1lzj1q7bm5x9cwz00bk17aalnc4x-atk-2.28.1-dev/lib 
patching script interpreter paths in /nix/store/ii8b1lzj1q7bm5x9cwz00bk17aalnc4x-atk-2.28.1-dev
checking for references to /tmp/nix-build-atk-2.28.1.drv-0 in /nix/store/ii8b1lzj1q7bm5x9cwz00bk17aalnc4x-atk-2.28.1-dev...
```

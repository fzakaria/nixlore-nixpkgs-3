From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.1 -> 0.9.2
Date: Wed, 03 Oct 2018 15:17:09 +0000
Message-ID: <47767.c426676150@nixpkgs.nixlore.dev>
In-Reply-To: <47767@nixpkgs.nixlore.dev>
References: <47767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47767#issuecomment-426676150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47767&attempt_id=49bdd77d-5343-45e1-9da0-0da39ea624a0)

Attempted: libmesode

Partial log (click to expand)
```
 /nix/store/8z916jw6wslyy089hr0s8mr0x75gjaxg-coreutils-8.30/bin/install -c -m 644 libmesode.pc '/nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2
shrinking /nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2/lib/libmesode.so.0.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2/lib
patching script interpreter paths in /nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2
checking for references to /build in /nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2...
/nix/store/nw3jxmjx7r2685pqz943y58z0m9vdh2i-libmesode-0.9.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sat, 09 Jun 2018 17:28:38 +0000
Message-ID: <41722.c395985785@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-395985785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=14219302-6390-4e3d-a963-42ada74ed6a3)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/bin/crypt_and_hash
shrinking /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/bin/aescrypt2
shrinking /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/lib/libmbedcrypto.so.2.10.0
shrinking /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/lib/libmbedx509.so.2.10.0
shrinking /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/lib/libmbedtls.so.2.10.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/lib  /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0/bin
patching script interpreter paths in /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0
checking for references to /build in /nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0...
/nix/store/f74df1im3bjgidd99cpkjbm6am0c30lz-mbedtls-2.10.0
```

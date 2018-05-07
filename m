From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.8.0 -> 2.9.0
Date: Mon, 07 May 2018 07:28:28 +0000
Message-ID: <40076.c386982244@nixpkgs.nixlore.dev>
In-Reply-To: <40076@nixpkgs.nixlore.dev>
References: <40076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40076#issuecomment-386982244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40076&attempt_id=db84c4ad-d09f-4979-b491-9bdb241b1daa)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/bin/mbedtls_crypt_and_hash
shrinking /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/bin/mbedtls_aescrypt2
shrinking /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/lib/libmbedcrypto.so.2
shrinking /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/lib/libmbedx509.so.0
shrinking /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/lib/libmbedtls.so.10
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/lib  /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0/bin
patching script interpreter paths in /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0
checking for references to /build in /nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0...
/nix/store/0gy9ryqggljnj55b9gk8h49y4yx39bw6-mbedtls-2.9.0
```

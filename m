From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.4 -> 1.9.5
Date: Wed, 02 May 2018 22:40:17 +0000
Message-ID: <39892.c386143505@nixpkgs.nixlore.dev>
In-Reply-To: <39892@nixpkgs.nixlore.dev>
References: <39892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39892#issuecomment-386143505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39892&attempt_id=58e89801-548b-4d42-bda4-c5e5f9f855d7)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5
shrinking /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5/lib/libbson-1.0.so.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5/lib
patching script interpreter paths in /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5
checking for references to /build in /nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5...
/nix/store/44cdjdpszf1m03xkrklg80l0jcp3l1rk-libbson-1.9.5
```

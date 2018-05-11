From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.13 -> 1.14
Date: Fri, 11 May 2018 06:40:01 +0000
Message-ID: <40312.c388275256@nixpkgs.nixlore.dev>
In-Reply-To: <40312@nixpkgs.nixlore.dev>
References: <40312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40312#issuecomment-388275256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40312&attempt_id=243eb928-4ee2-4822-81cc-f7cc22fb8f5b)

Attempted: wayland-protocols

Partial log (click to expand)
```
gcc -DMONOLITH -I.. -I../include  -fPIC -DOPENSSL_PIC -DOPENSSL_THREADS -D_REENTRANT -DDSO_DLFCN -DHAVE_DLFCN_H -Wa,--noexecstack -O3 -Wall -DSHA1_ASM -DSHA256_ASM -DSHA512_ASM   -c -o ca.o ca.c
gcc -DMONOLITH -I.. -I../include  -fPIC -DOPENSSL_PIC -DOPENSSL_THREADS -D_REENTRANT -DDSO_DLFCN -DHAVE_DLFCN_H -Wa,--noexecstack -O3 -Wall -DSHA1_ASM -DSHA256_ASM -DSHA512_ASM   -c -o pkcs7.o pkcs7.c
gcc -DMONOLITH -I.. -I../include  -fPIC -DOPENSSL_PIC -DOPENSSL_THREADS -D_REENTRANT -DDSO_DLFCN -DHAVE_DLFCN_H -Wa,--noexecstack -O3 -Wall -DSHA1_ASM -DSHA256_ASM -DSHA512_ASM   -c -o crl2p7.o crl2p7.c
gcc -DMONOLITH -I.. -I../include  -fPIC -DOPENSSL_PIC -DOPENSSL_THREADS -D_REENTRANT -DDSO_DLFCN -DHAVE_DLFCN_H -Wa,--noexecstack -O3 -Wall -DSHA1_ASM -DSHA256_ASM -DSHA512_ASM   -c -o crl.o crl.c
building of '/nix/store/ghiafj94z1jd682rvqn36n3lvplgmaz9-openssl-1.0.2o.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nlw4zflc3hsmamd7mzxvix9hcy5247b0-python-2.7.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d4jcrcsmk5m9c33aglaklwwbwhq4x9pk-libxml2-2.9.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y3rlpriwcr7imgq8j2schglc6bd3pjxd-wayland-1.15.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0ib8k3mdjh1r6g4z5wh9jaxf3ff0pkwm-wayland-protocols-1.14.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0ib8k3mdjh1r6g4z5wh9jaxf3ff0pkwm-wayland-protocols-1.14.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: 1.0.2o -> 1.0.2p
Date: Wed, 15 Aug 2018 21:53:26 +0000
Message-ID: <45081.c413350313@nixpkgs.nixlore.dev>
In-Reply-To: <45081@nixpkgs.nixlore.dev>
References: <45081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45081#issuecomment-413350313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45081&attempt_id=0e6a7921-9fbf-417d-860b-0cd0ab0dc634)

Attempted: openssl_1_0_2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/d7gx2j7qipi7zx2a8d988xm1420z29qv-openssl-1.0.2p
checking for references to /build in /nix/store/d7gx2j7qipi7zx2a8d988xm1420z29qv-openssl-1.0.2p...
shrinking RPATHs of ELF executables and libraries in /nix/store/kcx372qjviph1lczc7wvy8xya6jz0vkn-openssl-1.0.2p-man
gzipping man pages under /nix/store/kcx372qjviph1lczc7wvy8xya6jz0vkn-openssl-1.0.2p-man/share/man/
patching script interpreter paths in /nix/store/kcx372qjviph1lczc7wvy8xya6jz0vkn-openssl-1.0.2p-man
checking for references to /build in /nix/store/kcx372qjviph1lczc7wvy8xya6jz0vkn-openssl-1.0.2p-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/dgmvxvl31r306k07019r4ixf0ffww8vn-openssl-1.0.2p-debug
patching script interpreter paths in /nix/store/dgmvxvl31r306k07019r4ixf0ffww8vn-openssl-1.0.2p-debug
checking for references to /build in /nix/store/dgmvxvl31r306k07019r4ixf0ffww8vn-openssl-1.0.2p-debug...
/nix/store/nakk7lh96wbi2j1fammmvirhs6ii7k9q-openssl-1.0.2p-bin
```

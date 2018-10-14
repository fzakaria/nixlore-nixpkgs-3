From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 18:07:41 +0000
Message-ID: <39125.c429648313@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429648313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=a3ccc8e6-c62b-4428-ae17-c8edb551c9ae)

Attempted: saga, saga_2_3_2

Partial log (click to expand)
```
shrinking /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/lib/saga/libclimate_tools.so
shrinking /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/lib/libsaga_gdi-2.3.2.so
shrinking /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/lib/libsaga_api-2.3.2.so
gzipping man pages under /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/lib  /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2/bin
patching script interpreter paths in /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2
checking for references to /build in /nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2...
/nix/store/1i05ni60gb6ldyg27qqgh0xwr8lkil9q-saga-6.3.0
/nix/store/nrp8r6k77mcgfpvmvvccqq52vibywwln-saga-2.3.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.termonad: Add dontCheck and remove from dont-distribute-packages.
Date: Sun, 02 Sep 2018 15:28:43 +0000
Message-ID: <45690.c417938674@nixpkgs.nixlore.dev>
In-Reply-To: <45690@nixpkgs.nixlore.dev>
References: <45690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45690#issuecomment-417938674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45690&attempt_id=d074f78b-525b-4178-9601-65b2c031cefe)

Attempted: haskellPackages.termonad

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/b27g6fxv9g90iwc3akhf46ss7s1spwwz-termonad-0.2.1.0-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b27g6fxv9g90iwc3akhf46ss7s1spwwz-termonad-0.2.1.0-data
checking for references to /build in /nix/store/b27g6fxv9g90iwc3akhf46ss7s1spwwz-termonad-0.2.1.0-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/9x8x7y4i7jb7g8vqmxppsflwkf62vf3g-termonad-0.2.1.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9x8x7y4i7jb7g8vqmxppsflwkf62vf3g-termonad-0.2.1.0-doc
checking for references to /build in /nix/store/9x8x7y4i7jb7g8vqmxppsflwkf62vf3g-termonad-0.2.1.0-doc...
/nix/store/8cjsn8nqg21zf7ziizd0mr3swrpr7n0y-termonad-0.2.1.0
```

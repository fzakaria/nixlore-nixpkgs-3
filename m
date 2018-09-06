From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genanki: init at 0.6.0
Date: Thu, 06 Sep 2018 16:08:25 +0000
Message-ID: <46140.c419151525@nixpkgs.nixlore.dev>
In-Reply-To: <46140@nixpkgs.nixlore.dev>
References: <46140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46140#issuecomment-419151525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46140&attempt_id=227024a6-6138-4a8b-b946-7676437c33ab)

Attempted: python3.pkgs.genanki

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.genanki

Partial log (click to expand)
```
Installing collected packages: genanki
Successfully installed genanki-0.6.0
/build/genanki-0.6.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l0ng748xpzw7hj1cwbn1vcqwg878l0x1-python3.6-genanki-0.6.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0ng748xpzw7hj1cwbn1vcqwg878l0x1-python3.6-genanki-0.6.0/lib
patching script interpreter paths in /nix/store/l0ng748xpzw7hj1cwbn1vcqwg878l0x1-python3.6-genanki-0.6.0
checking for references to /build in /nix/store/l0ng748xpzw7hj1cwbn1vcqwg878l0x1-python3.6-genanki-0.6.0...
/nix/store/l0ng748xpzw7hj1cwbn1vcqwg878l0x1-python3.6-genanki-0.6.0
```

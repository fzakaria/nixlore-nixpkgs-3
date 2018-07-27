From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 12:51:15 +0000
Message-ID: <44017.c408409409@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408409409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44017&attempt_id=bc2348e9-4057-45f6-9844-2aed12ddfb32)

Attempted: android-file-transfer

Partial log (click to expand)
```
-- Installing: /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4/bin/aft-mtp-mount
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4
shrinking /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4/bin/aft-mtp-mount
shrinking /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4/bin/aft-mtp-cli
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4/lib  /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4/bin
patching script interpreter paths in /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4
checking for references to /build in /nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4...
/nix/store/b50hswmx58i4r455crgz7wvy2snmjm96-android-file-transfer-3.4
```

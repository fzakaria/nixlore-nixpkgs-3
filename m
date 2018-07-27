From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 22:15:26 +0000
Message-ID: <44017.c408552088@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408552088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44017&attempt_id=10dcf7e6-4ca6-4632-a266-0c4881f97ec0)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4
shrinking /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4/bin/android-file-transfer
shrinking /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4/bin/aft-mtp-mount
shrinking /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4/bin/aft-mtp-cli
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4/lib  /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4/bin
patching script interpreter paths in /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4
checking for references to /build in /nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4...
postPatchMkspecs
/nix/store/8jbn7da6anwazr3dpn28hqim7mgcb4x5-android-file-transfer-3.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 22:12:00 +0000
Message-ID: <44017.c408551493@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408551493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44017&attempt_id=aaf1aa18-fee0-4624-9a28-496ad54b0df4)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4
shrinking /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4/bin/aft-mtp-mount
shrinking /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4/bin/android-file-transfer
shrinking /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4/bin/aft-mtp-cli
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4/lib  /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4/bin
patching script interpreter paths in /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4
checking for references to /build in /nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4...
postPatchMkspecs
/nix/store/g36kkjw3wacbgqykdfrjba61js6nmh0m-android-file-transfer-3.4
```

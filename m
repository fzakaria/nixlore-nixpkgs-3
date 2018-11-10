From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.5 -> 3.6
Date: Sat, 10 Nov 2018 10:58:01 +0000
Message-ID: <50158.c437575685@nixpkgs.nixlore.dev>
In-Reply-To: <50158@nixpkgs.nixlore.dev>
References: <50158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50158#issuecomment-437575685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50158&attempt_id=d9f21647-bc1a-4a6e-8ae4-4629065bdad3)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6
shrinking /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6/bin/aft-mtp-mount
shrinking /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6/bin/android-file-transfer
shrinking /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6/bin/aft-mtp-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6/lib  /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6/bin
patching script interpreter paths in /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6
checking for references to /build in /nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6...
postPatchMkspecs
/nix/store/qg5v1fhg8pkmdq4cgpvdm3k5il8z53gd-android-file-transfer-3.6
```

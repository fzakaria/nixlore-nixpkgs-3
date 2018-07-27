From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 12:49:50 +0000
Message-ID: <44017.c408409112@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408409112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44017&attempt_id=2eeb4332-6a56-4055-9791-32bede5ad79f)

Attempted: android-file-transfer

Partial log (click to expand)
```
-- Installing: /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4/bin/aft-mtp-mount
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4
shrinking /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4/bin/aft-mtp-mount
shrinking /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4/bin/aft-mtp-cli
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4/lib  /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4/bin
patching script interpreter paths in /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4
checking for references to /build in /nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4...
/nix/store/bl5kbhmcjxx9il6i4pasxj5p9kgsxv2a-android-file-transfer-3.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.6 -> 3.7
Date: Tue, 20 Nov 2018 02:52:03 +0000
Message-ID: <50818.c440118607@nixpkgs.nixlore.dev>
In-Reply-To: <50818@nixpkgs.nixlore.dev>
References: <50818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50818#issuecomment-440118607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50818&attempt_id=b1b6df04-9066-4fc9-9616-7b834c57d5b7)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7
shrinking /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7/bin/aft-mtp-mount
shrinking /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7/bin/android-file-transfer
shrinking /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7/bin/aft-mtp-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7/lib  /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7/bin
patching script interpreter paths in /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7
checking for references to /build in /nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7...
postPatchMkspecs
/nix/store/psgx8nal189aavyc6smwqnpcyy11f0ii-android-file-transfer-3.7
```

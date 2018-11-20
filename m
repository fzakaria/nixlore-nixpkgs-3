From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.6 -> 3.7
Date: Tue, 20 Nov 2018 02:53:35 +0000
Message-ID: <50818.c440118859@nixpkgs.nixlore.dev>
In-Reply-To: <50818@nixpkgs.nixlore.dev>
References: <50818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50818#issuecomment-440118859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50818&attempt_id=fc0622c3-34c1-40d4-9acd-5a21e9f2294e)

Attempted: android-file-transfer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7
shrinking /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7/bin/android-file-transfer
shrinking /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7/bin/aft-mtp-mount
shrinking /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7/bin/aft-mtp-cli
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7/lib  /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7/bin
patching script interpreter paths in /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7
checking for references to /build in /nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7...
postPatchMkspecs
/nix/store/cryrsiwhgd5rzic0lisj8fwf93q1ndr0-android-file-transfer-3.7
```

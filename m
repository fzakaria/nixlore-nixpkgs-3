From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Drop_geoclue1_&_geoclue2:_2.4.8_=E2=86=92_2.4.1?= =?utf-8?q?0?=
Date: Sat, 21 Jul 2018 01:44:30 +0000
Message-ID: <43868.c406762140@nixpkgs.nixlore.dev>
In-Reply-To: <43868@nixpkgs.nixlore.dev>
References: <43868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43868#issuecomment-406762140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43868&attempt_id=45335c5e-d817-4db7-bc71-e3f6ea5cfea6)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x36nvp9n7z3imwb5sl4mffilq6b2lqkj-geoclue-2.4.10-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x36nvp9n7z3imwb5sl4mffilq6b2lqkj-geoclue-2.4.10-dev/lib
patching script interpreter paths in /nix/store/x36nvp9n7z3imwb5sl4mffilq6b2lqkj-geoclue-2.4.10-dev
checking for references to /build in /nix/store/x36nvp9n7z3imwb5sl4mffilq6b2lqkj-geoclue-2.4.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c8ssybkiqifmwhc3kr0ss8a2k3040k86-geoclue-2.4.10-devdoc
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c8ssybkiqifmwhc3kr0ss8a2k3040k86-geoclue-2.4.10-devdoc
checking for references to /build in /nix/store/c8ssybkiqifmwhc3kr0ss8a2k3040k86-geoclue-2.4.10-devdoc...
/nix/store/vsd5n5drkd4kdxb9nfch986f5gxvgr9y-geoclue-2.4.10
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 4.0.2 -> 5.0.0
Date: Wed, 28 Feb 2018 10:10:05 +0000
Message-ID: <35943.c369191047@nixpkgs.nixlore.dev>
In-Reply-To: <35943@nixpkgs.nixlore.dev>
References: <35943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35943#issuecomment-369191047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35943&attempt_id=53caeea6-ad5f-4d5b-87b9-6167b03ebf72)

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0
shrinking /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0/lib/libopenvdb.so.5.0.0
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0/lib
patching script interpreter paths in /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0
checking for references to /build in /nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0...
/nix/store/7ix9gb9g97qvms1f0rxpvcrv814f9y11-openvdb-5.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.7.2 -> 0.8.0
Date: Tue, 27 Feb 2018 06:23:03 +0000
Message-ID: <35819.c368760758@nixpkgs.nixlore.dev>
In-Reply-To: <35819@nixpkgs.nixlore.dev>
References: <35819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35819#issuecomment-368760758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35819&attempt_id=35906e2b-d18c-4d1a-8b3e-06a109c9d82a)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yf0yirm3ncl34x9zjsis7419rlmznbkz-libxkbcommon-0.8.0/lib
patching script interpreter paths in /nix/store/yf0yirm3ncl34x9zjsis7419rlmznbkz-libxkbcommon-0.8.0
checking for references to /build in /nix/store/yf0yirm3ncl34x9zjsis7419rlmznbkz-libxkbcommon-0.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/z4j4zz32lxxh1yn532ncxxr8zsiw0pqi-libxkbcommon-0.8.0-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4j4zz32lxxh1yn532ncxxr8zsiw0pqi-libxkbcommon-0.8.0-dev/lib
patching script interpreter paths in /nix/store/z4j4zz32lxxh1yn532ncxxr8zsiw0pqi-libxkbcommon-0.8.0-dev
checking for references to /build in /nix/store/z4j4zz32lxxh1yn532ncxxr8zsiw0pqi-libxkbcommon-0.8.0-dev...
/nix/store/yf0yirm3ncl34x9zjsis7419rlmznbkz-libxkbcommon-0.8.0
```

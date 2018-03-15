From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.11.0 -> 4.12.2, fix build
Date: Thu, 15 Mar 2018 13:29:25 +0000
Message-ID: <37101.c373375597@nixpkgs.nixlore.dev>
In-Reply-To: <37101@nixpkgs.nixlore.dev>
References: <37101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37101#issuecomment-373375597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37101&attempt_id=0a315559-56cf-44a5-b062-495fc8bcfa88)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib/libitkv3p_netlib-4.12.so.1
shrinking /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib/libitknetlib-4.12.so.1
shrinking /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib/libitkvcl-4.12.so.1
shrinking /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib/libitksys-4.12.so.1
shrinking /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib/libitkdouble-conversion-4.12.so.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/lib  /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2/bin
patching script interpreter paths in /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2
checking for references to /build in /nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2...
/nix/store/z4cqw6ws3v52qx4vv0h1z7a18y1j1ph3-itk-4.12.2
```

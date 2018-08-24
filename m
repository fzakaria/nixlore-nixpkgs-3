From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexi: Fixes build with QT5.11
Date: Fri, 24 Aug 2018 17:20:36 +0000
Message-ID: <45589.c415825050@nixpkgs.nixlore.dev>
In-Reply-To: <45589@nixpkgs.nixlore.dev>
References: <45589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45589#issuecomment-415825050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45589&attempt_id=f0c141c9-8b50-4dd4-bff3-c5af16becad8)

Attempted: kexi

Partial log (click to expand)
```
shrinking /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/lib/libkformdesigner3.1.so.3.1.0
shrinking /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/lib/libkeximigrate3.1.so.3.1.0
shrinking /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/lib/libkexiextendedwidgets3.1.so.3.1.0
shrinking /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/bin/kexi-3.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/lib  /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0/bin
patching script interpreter paths in /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0
checking for references to /build in /nix/store/yzym46pw64p8syfkc5a4ddvh2fs5r7cv-kexi-3.1.0...
postPatchMkspecs
postPatchMkspecs
```

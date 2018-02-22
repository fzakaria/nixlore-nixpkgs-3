From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 07:48:08 +0000
Message-ID: <35308.c367594633@nixpkgs.nixlore.dev>
In-Reply-To: <35308@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#issuecomment-367594633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35308&attempt_id=20d2b7d3-bca8-4a53-bf69-347eed2a2e75)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8
shrinking /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8/lib/libAppStreamQt.so.0.11.8
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8/lib 
patching script interpreter paths in /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8
checking for references to /tmp/nix-build-appstream-qt-0.11.8.drv-0 in /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8...
postPatchMkspecs
postPatchMkspecs
/nix/store/fhfxd8q2zn8xxpb7k4051khh8whwyl6v-appstream-0.11.8
/nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8
```

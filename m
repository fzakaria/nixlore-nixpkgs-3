From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.8.6 -> 2.8.7
Date: Thu, 28 Jun 2018 05:47:00 +0000
Message-ID: <42708.c400917804@nixpkgs.nixlore.dev>
In-Reply-To: <42708@nixpkgs.nixlore.dev>
References: <42708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42708#issuecomment-400917804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42708&attempt_id=6ff2dbe6-21e9-4a6b-900c-9376d7df175d)

Attempted: gdcm

Partial log (click to expand)
```
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmcharls.so.1.1
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmopenjp2.so.2.1.1
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmjpeg16.so.2.8.7
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmjpeg12.so.2.8.7
shrinking /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib/libgdcmjpeg8.so.2.8.7
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/lib  /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7/bin
patching script interpreter paths in /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7
checking for references to /build in /nix/store/s68y1cc68qgd987v15wvcn40gwy9vgqa-gdcm-2.8.7...
```

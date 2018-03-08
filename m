From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.6.4 -> 2.8.4
Date: Thu, 08 Mar 2018 14:47:46 +0000
Message-ID: <36525.c371508251@nixpkgs.nixlore.dev>
In-Reply-To: <36525@nixpkgs.nixlore.dev>
References: <36525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36525#issuecomment-371508251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36525&attempt_id=63d77cb0-f442-4969-b27c-c2be879ef93c)

Partial log (click to expand)
```
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmcharls.so.1.1
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmopenjp2.so.2.1.1
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmexpat.so.2.0.0
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmjpeg16.so.2.8.4
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmjpeg12.so.2.8.4
shrinking /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib/libgdcmjpeg8.so.2.8.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/lib  /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4/bin
patching script interpreter paths in /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4
checking for references to /build in /nix/store/698ijvphply0qnx2mhbvdib1kffzs198-gdcm-2.8.4...
```

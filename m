From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 2.6.4 -> 2.8.4
Date: Thu, 08 Mar 2018 14:58:04 +0000
Message-ID: <36525.c371511559@nixpkgs.nixlore.dev>
In-Reply-To: <36525@nixpkgs.nixlore.dev>
References: <36525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36525#issuecomment-371511559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36525&attempt_id=9de0ed9a-9f63-42e0-a468-a63343bed394)

Partial log (click to expand)
```
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmuuid.so.2.8.4
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmIOD.so.2.8.4
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmMEXD.so.2.8.4
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmDSED.so.2.8.4
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmjpeg16.so.2.8.4
shrinking /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib/libgdcmCommon.so.2.8.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/lib  /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4/bin 
patching script interpreter paths in /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4
checking for references to /tmp/nix-build-gdcm-2.8.4.drv-0 in /nix/store/bqj3bkqyb9cz4lqffcbmd0k31lvx2wya-gdcm-2.8.4...
```

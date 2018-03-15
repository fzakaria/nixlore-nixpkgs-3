From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.11.0 -> 4.12.2, fix build
Date: Thu, 15 Mar 2018 14:11:32 +0000
Message-ID: <37101.c373388975@nixpkgs.nixlore.dev>
In-Reply-To: <37101@nixpkgs.nixlore.dev>
References: <37101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37101#issuecomment-373388975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37101&attempt_id=d443b843-67d1-49d3-8576-85cc93d5ef61)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libITKVtkGlue-4.12.so.1
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libitkgdcmjpeg12-4.12.so.1
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libITKTransform-4.12.so.1
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libitktiff-4.12.so.1
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libITKIOBioRad-4.12.so.1
shrinking /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib/libitkgdcmsocketxx-4.12.so.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/lib  /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2/bin
patching script interpreter paths in /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2
checking for references to /build in /nix/store/k2p40jf3p2vjhldj1znc6vl5xasn6k6z-itk-4.12.2...
```

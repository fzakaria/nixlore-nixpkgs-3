From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.12.2 -> 4.13.0
Date: Sat, 31 Mar 2018 13:40:42 +0000
Message-ID: <38221.c377693842@nixpkgs.nixlore.dev>
In-Reply-To: <38221@nixpkgs.nixlore.dev>
References: <38221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38221#issuecomment-377693842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38221&attempt_id=57654834-f8b5-4989-bc73-9eac56237d3d)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib/libITKWatersheds-4.13.so.1
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib/libITKReview-4.13.so.1
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib/libITKVideoCore-4.13.so.1
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib/libITKVideoIO-4.13.so.1
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib/libITKVtkGlue-4.13.so.1
shrinking /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/bin/itkTestDriver
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/lib  /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0/bin
patching script interpreter paths in /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0
checking for references to /build in /nix/store/9dfpbhp02y597y9zw3xvdcjsb8w3gqjv-itk-4.13.0...
```

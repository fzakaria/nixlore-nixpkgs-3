From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 02:33:28 +0000
Message-ID: <37824.c376029662@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376029662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=39ccb45f-df07-4a34-8efc-7c1bc6450237)

Attempted: libusb1

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/mf03x4vbg2hvpjvxg3g56s310fqgspmc-libusb-1.0.22-dev/lib/pkgconfig/libusb-1.0.pc' includedir to output /nix/store/mf03x4vbg2hvpjvxg3g56s310fqgspmc-libusb-1.0.22-dev
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cs0kzj6ip4x3pjdx8aczr7gn24w0si3v-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/cs0kzj6ip4x3pjdx8aczr7gn24w0si3v-libusb-1.0.22
/nix/store/cs0kzj6ip4x3pjdx8aczr7gn24w0si3v-libusb-1.0.22/lib/libusb-1.0.0.dylib: fixing dylib
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf03x4vbg2hvpjvxg3g56s310fqgspmc-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/mf03x4vbg2hvpjvxg3g56s310fqgspmc-libusb-1.0.22-dev
/nix/store/cs0kzj6ip4x3pjdx8aczr7gn24w0si3v-libusb-1.0.22
```

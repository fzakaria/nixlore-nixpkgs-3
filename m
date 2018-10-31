From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 1.7.0 -> 1.8.0
Date: Wed, 31 Oct 2018 19:27:43 +0000
Message-ID: <49544.c434817172@nixpkgs.nixlore.dev>
In-Reply-To: <49544@nixpkgs.nixlore.dev>
References: <49544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49544#issuecomment-434817172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49544&attempt_id=892c99c6-f687-436b-a25b-971dc53abd66)

Attempted: openh264

Partial log (click to expand)
```
  cp -a libopenh264.4.dylib /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0/lib ; \
  cp -a libopenh264.dylib /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0/lib ; \
fi
mkdir -p /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0/lib/pkgconfig
install -m 644 openh264.pc /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0/lib/pkgconfig
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0/lib
patching script interpreter paths in /nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0
/nix/store/pd7vw6a2b9g4jkwl7gllvnd3a5sd5a18-openh264-1.8.0
```

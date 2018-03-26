From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: 1.0.21 -> 1.0.22
Date: Mon, 26 Mar 2018 01:13:31 +0000
Message-ID: <37824.c376020130@nixpkgs.nixlore.dev>
In-Reply-To: <37824@nixpkgs.nixlore.dev>
References: <37824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37824#issuecomment-376020130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37824&attempt_id=1eca95ed-2063-4e78-87e2-2322b04469ae)

Attempted: libusb1

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/jhrh88wljpmh7bmjjnisn8944dg4c3m6-libusb-1.0.22-dev/lib/pkgconfig/libusb-1.0.pc' includedir to output /nix/store/jhrh88wljpmh7bmjjnisn8944dg4c3m6-libusb-1.0.22-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0kdyd0ak13lpgqjf1xrwf9z9rp9ivgng-libusb-1.0.22/lib
patching script interpreter paths in /nix/store/0kdyd0ak13lpgqjf1xrwf9z9rp9ivgng-libusb-1.0.22
/nix/store/0kdyd0ak13lpgqjf1xrwf9z9rp9ivgng-libusb-1.0.22/lib/libusb-1.0.0.dylib: fixing dylib
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhrh88wljpmh7bmjjnisn8944dg4c3m6-libusb-1.0.22-dev/lib
patching script interpreter paths in /nix/store/jhrh88wljpmh7bmjjnisn8944dg4c3m6-libusb-1.0.22-dev
/nix/store/0kdyd0ak13lpgqjf1xrwf9z9rp9ivgng-libusb-1.0.22
```

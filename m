From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 10:33:43 +0000
Message-ID: <45564.c415959873@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415959873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=c2122e39-de71-4d71-9d08-e4c578fc6d43)

Attempted: haskellPackages.tensorflow

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fgcdd6a82204lgfwimd2lgj2d6pvpz4w-tensorflow-0.2.0.0/lib
patching script interpreter paths in /nix/store/fgcdd6a82204lgfwimd2lgj2d6pvpz4w-tensorflow-0.2.0.0
checking for references to /build in /nix/store/fgcdd6a82204lgfwimd2lgj2d6pvpz4w-tensorflow-0.2.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/2ipp8gsifg9w8jn4mzkhdfsgxbplgq09-tensorflow-0.2.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2ipp8gsifg9w8jn4mzkhdfsgxbplgq09-tensorflow-0.2.0.0-doc
checking for references to /build in /nix/store/2ipp8gsifg9w8jn4mzkhdfsgxbplgq09-tensorflow-0.2.0.0-doc...
/nix/store/fgcdd6a82204lgfwimd2lgj2d6pvpz4w-tensorflow-0.2.0.0
```

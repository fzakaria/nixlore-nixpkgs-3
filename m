From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.11.0 -> 1.13.0
Date: Sun, 22 Jul 2018 10:42:13 +0000
Message-ID: <43962.c406856629@nixpkgs.nixlore.dev>
In-Reply-To: <43962@nixpkgs.nixlore.dev>
References: <43962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43962#issuecomment-406856629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43962&attempt_id=e16e300c-ebfb-4bbb-bf25-8f50053aa9dd)

Attempted: rustup

Partial log (click to expand)
```
/nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0/bin /build/source
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0
shrinking /nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0/bin/rustup
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0/bin
patching script interpreter paths in /nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0
checking for references to /build in /nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0...
/nix/store/jkm8z12qlhwyvikgsxy04n8vmbrsh56h-rustup-1.13.0
```

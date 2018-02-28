From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sassc: 3.4.5 -> 3.4.8
Date: Wed, 28 Feb 2018 17:35:10 +0000
Message-ID: <36010.c369318339@nixpkgs.nixlore.dev>
In-Reply-To: <36010@nixpkgs.nixlore.dev>
References: <36010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36010#issuecomment-369318339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36010&attempt_id=c8ec7928-1cf8-4e71-accc-0e8185412d31)

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/sassc-3.4.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8
shrinking /nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8/bin/sassc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8/bin
patching script interpreter paths in /nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8
checking for references to /build in /nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8...
/nix/store/ymiqaqy5hrv5xnk992gi614pinhz2w1i-sassc-3.4.8
```

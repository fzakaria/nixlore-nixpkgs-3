From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpp-gsl: treat sign-conversion as warning
Date: Fri, 09 Mar 2018 14:20:11 +0000
Message-ID: <36630.c371824857@nixpkgs.nixlore.dev>
In-Reply-To: <36630@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630#issuecomment-371824857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36630&attempt_id=3fe0eed4-74e5-4621-8672-94ca87ed0910)

Partial log (click to expand)
```
-- Installing: /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06/include/gsl/gsl_byte
-- Installing: /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06/include/gsl/gsl_assert
-- Installing: /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06/include/gsl/gsl_algorithm
-- Installing: /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06/include/gsl/gsl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06
checking for references to /build in /nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06...
/nix/store/1h8qyys4fgsc2ymzi01k1i2691agmi3w-GSL-unstable-2018-03-06
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: init at 2.0.2
Date: Thu, 13 Sep 2018 19:15:13 +0000
Message-ID: <46610.c421120348@nixpkgs.nixlore.dev>
In-Reply-To: <46610@nixpkgs.nixlore.dev>
References: <46610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46610#issuecomment-421120348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46610&attempt_id=72690102-f555-439e-be7d-23ef6d866b98)

Attempted: scalapack

Partial log (click to expand)
```
-- Installing: /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-config-version.cmake
-- Installing: /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets.cmake
-- Installing: /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2/lib
patching script interpreter paths in /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2
checking for references to /build in /nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2...
/nix/store/sxxcspkgp36vm6hs8nnp3xa8w9gm06p9-scalapack-2.0.2
```

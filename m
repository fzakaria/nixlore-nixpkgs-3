From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 14:10:16 +0000
Message-ID: <45869.c417676281@nixpkgs.nixlore.dev>
In-Reply-To: <45869@nixpkgs.nixlore.dev>
References: <45869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45869#issuecomment-417676281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45869&attempt_id=3ca6712b-bfeb-4841-8987-c0954ac3c429)

Attempted: curaengine

Partial log (click to expand)
```
-- Installing: /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1/bin/CuraEngine
-- Set runtime path of "/nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1/bin/CuraEngine" to "/nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1/lib"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1
shrinking /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1/bin/CuraEngine
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1/bin
patching script interpreter paths in /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1
checking for references to /build in /nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1...
/nix/store/lwvl0jpzp28jn1lhsngxrp1wyzsf1cif-curaengine-3.4.1
```

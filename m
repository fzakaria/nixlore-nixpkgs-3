From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Mon, 09 Jul 2018 00:02:16 +0000
Message-ID: <43234.c403327617@nixpkgs.nixlore.dev>
In-Reply-To: <43234@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#issuecomment-403327617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43234&attempt_id=3e28f4aa-771b-46d9-888c-a38a28e57deb)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1
shrinking /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1/lib/libopenblas_armv8p-r0.3.1.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1/lib  /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1
checking for references to /build in /nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1...
/nix/store/80kfvybz079mmazc35n3ail0r2gf0mv8-openblas-0.3.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.77 -> 0.78
Date: Wed, 08 Aug 2018 21:20:04 +0000
Message-ID: <44762.c411556208@nixpkgs.nixlore.dev>
In-Reply-To: <44762@nixpkgs.nixlore.dev>
References: <44762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44762#issuecomment-411556208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44762&attempt_id=39b257c1-4898-4d6d-9aa2-4ad5a0d73de7)

Attempted: jimtcl

Partial log (click to expand)
```
mkdir -p /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78/lib/pkgconfig
cp jimtcl.pc /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78
shrinking /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78/bin/jimsh
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78/lib  /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78/bin
patching script interpreter paths in /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78
checking for references to /build in /nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78...
/nix/store/mlpczzrp34v2lhcbip12as2g3xxpk6wq-jimtcl-0.78
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.9.0 -> 0.10.0
Date: Wed, 01 Aug 2018 20:13:53 +0000
Message-ID: <44313.c409706830@nixpkgs.nixlore.dev>
In-Reply-To: <44313@nixpkgs.nixlore.dev>
References: <44313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44313#issuecomment-409706830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44313&attempt_id=dab23608-f83a-4e6c-97bc-4ec455703076)

Attempted: proselint

Partial log (click to expand)
```
Successfully installed proselint-0.10.0
/build/proselint-0.10.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0/lib  /nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0/bin
patching script interpreter paths in /nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0
checking for references to /build in /nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0...
wrapping `/nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0/bin/proselint'...
/nix/store/cp0wx10zd4m7j236vahchy6d206zzd34-proselint-0.10.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9 -> 2.0.9.4
Date: Thu, 20 Sep 2018 22:44:43 +0000
Message-ID: <47072.c423358154@nixpkgs.nixlore.dev>
In-Reply-To: <47072@nixpkgs.nixlore.dev>
References: <47072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47072#issuecomment-423358154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47072&attempt_id=654b5297-5587-4236-8524-43db92bf6057)

Attempted: deepin.dtkcore

Partial log (click to expand)
```
shrinking /nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4/lib/libdtk-2.0.6/DCore/bin/deepin-os-release
shrinking /nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4/lib/dtk2/dtk-settings
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4/lib
patching script interpreter paths in /nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4
checking for references to /build in /nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4...
wrapping `/nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4/lib/dtk2/dtk-translate.py'...
wrapping `/nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4/lib/dtk2/dtk-license.py'...
postPatchMkspecs
/nix/store/hsfrm5zfr85wwv0z3jp2cikpbx0gdf3x-dtkcore-2.0.9.4
```

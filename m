From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.92 -> 2.4.93
Date: Wed, 08 Aug 2018 21:05:09 +0000
Message-ID: <44759.c411551985@nixpkgs.nixlore.dev>
In-Reply-To: <44759@nixpkgs.nixlore.dev>
References: <44759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44759#issuecomment-411551985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44759&attempt_id=7ab232dd-98b4-48bc-a8fb-973411cbb155)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin/modetest
shrinking /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin/proptest
shrinking /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin/modeprint
shrinking /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin/kms-universal-planes
shrinking /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin/kms-steal-crtc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin/bin
patching script interpreter paths in /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin
checking for references to /build in /nix/store/2j5marcrp5fy584yq2w5ak1byzc4g4jd-libdrm-2.4.93-bin...
/nix/store/0h38f9c251galkvp0550mcfssniipi7b-libdrm-2.4.93
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.93 -> 2.4.94
Date: Fri, 07 Sep 2018 02:01:37 +0000
Message-ID: <46259.c419296626@nixpkgs.nixlore.dev>
In-Reply-To: <46259@nixpkgs.nixlore.dev>
References: <46259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46259#issuecomment-419296626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46259&attempt_id=dcef9cd3-abef-4832-8c78-797d7ab93df8)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin/modeprint
shrinking /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin/kms-universal-planes
shrinking /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin/modetest
shrinking /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin/drmdevice
shrinking /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin/kmstest
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin/bin
patching script interpreter paths in /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin
checking for references to /build in /nix/store/wws4ffc9r4dxq4lg4biyj8zkp0wcjrq4-libdrm-2.4.94-bin...
/nix/store/z35vy7hhfmsi7vcnawr38mngm71xr8by-libdrm-2.4.94
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: fix path to mobile broadband provider file
Date: Wed, 01 Aug 2018 13:10:51 +0000
Message-ID: <44302.c409569169@nixpkgs.nixlore.dev>
In-Reply-To: <44302@nixpkgs.nixlore.dev>
References: <44302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44302#issuecomment-409569169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44302&attempt_id=03a76a60-e9d8-4fa5-9139-b32ec41f265c)

Attempted: plasma-nm

Partial log (click to expand)
```
shrinking /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2/lib/qt-5.11/plugins/libplasmanetworkmanagement_iodineui.so
shrinking /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2/lib/qt-5.11/plugins/libplasmanetworkmanagement_fortisslvpnui.so
shrinking /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2/lib/qt-5.11/plugins/kcm_networkmanagement.so
shrinking /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2/lib/qt-5.11/plugins/kf5/kded/networkmanagement.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2/lib
patching script interpreter paths in /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2
checking for references to /build in /nix/store/b6cq2p4ya0c2nfjfhc165h4prsmwxn6c-plasma-nm-5.13.2...
postPatchMkspecs
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe-money: Fix dependencies for safe-money-*
Date: Mon, 10 Sep 2018 11:55:34 +0000
Message-ID: <46479.c419886865@nixpkgs.nixlore.dev>
In-Reply-To: <46479@nixpkgs.nixlore.dev>
References: <46479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46479#issuecomment-419886865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46479&attempt_id=7383b8cd-648a-46c7-bd31-15913d8b5624)

Attempted: haskellPackages.safe-money-aeson, haskellPackages.safe-money-store, haskellPackages.safe-money-cereal, haskellPackages.safe-money-serialise, haskellPackages.safe-money-xmlbf

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/ydrgb5l4r29w4p569270hmqr0biaaa85-safe-money-xmlbf-0.1-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ydrgb5l4r29w4p569270hmqr0biaaa85-safe-money-xmlbf-0.1-doc
checking for references to /build in /nix/store/ydrgb5l4r29w4p569270hmqr0biaaa85-safe-money-xmlbf-0.1-doc...
/nix/store/ybvajp2zq6d0sz9zzmfpjysxsn04854h-safe-money-aeson-0.1
/nix/store/rbvspk5ps4k3vwyq0cdjqdz0czmybz73-safe-money-store-0.1
/nix/store/jbxpivj021rqk8dh9hk0zp1iq0b0hv9j-safe-money-cereal-0.1
/nix/store/ky6475ydxr2314fswr1ib2s4p2ikajlp-safe-money-serialise-0.1
/nix/store/8phzvvb9kra1cv2dw0v0kvfkjx3zkjvf-safe-money-xmlbf-0.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cni-plugins: 0.7.1 -> 0.7.3
Date: Sat, 15 Sep 2018 14:25:46 +0000
Message-ID: <46698.c421578447@nixpkgs.nixlore.dev>
In-Reply-To: <46698@nixpkgs.nixlore.dev>
References: <46698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46698#issuecomment-421578447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46698&attempt_id=96db494d-8411-4d90-b96e-fabb9da7364a)

Attempted: cni-plugins

Partial log (click to expand)
```
shrinking /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin/flannel
shrinking /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin/ipvlan
shrinking /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin/dhcp
shrinking /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin/vlan
shrinking /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin/ptp
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3/bin
patching script interpreter paths in /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3
checking for references to /build in /nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3...
/nix/store/lr19cn245539vqr5fd29ciglqqxl7755-cni-plugins-0.7.3
```

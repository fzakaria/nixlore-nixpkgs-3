From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Sun, 02 Sep 2018 01:34:34 +0000
Message-ID: <45195.c417898652@nixpkgs.nixlore.dev>
In-Reply-To: <45195@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#issuecomment-417898652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45195&attempt_id=b59b55f4-ea5e-4568-aa26-8a16f03ded4a)

Attempted: vulkan-loader, vulkan-validation-layers, spirv-tools, vulkan-headers

The following builds were skipped because they don't evaluate on x86_64-linux: glslang-git

Partial log (click to expand)
```
shrinking /nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0/lib/libVkLayer_object_tracker.so
shrinking /nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0/lib/libVkLayer_parameter_validation.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0/lib
patching script interpreter paths in /nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0
checking for references to /build in /nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0...
/nix/store/jj0ja5p1sfcl8rqnfvcchaygrg3wwa6d-vulkan-loader-1.1.82.0
/nix/store/2w8h9y2a9lygd7shdazsk62k2vyvrsh0-vulkan-validation-layers-1.1.82.0
/nix/store/89vr7fygnhh7ibkkqx03mckgnrp55cwb-spirv-tools-2018-07-04
/nix/store/aysxshfzf9a8xy13mnflpcc0pz4z2ssb-vulkan-headers-1.1.82.0
```

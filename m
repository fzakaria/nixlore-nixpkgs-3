From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan: 1.1.77.0 -> 1.1.82.1
Date: Sun, 02 Sep 2018 01:31:22 +0000
Message-ID: <45195.c417898578@nixpkgs.nixlore.dev>
In-Reply-To: <45195@nixpkgs.nixlore.dev>
References: <45195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45195#issuecomment-417898578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45195&attempt_id=25350399-d390-4bd9-811d-cee669bca84f)

Attempted: vulkan-loader, vulkan-validation-layers, spirv-tools, vulkan-headers

The following builds were skipped because they don't evaluate on aarch64-linux: glslang-git

Partial log (click to expand)
```
shrinking /nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0/lib/libVkLayer_object_tracker.so
shrinking /nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0/lib/libVkLayer_core_validation.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0/lib
patching script interpreter paths in /nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0
checking for references to /build in /nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0...
/nix/store/0fyajwrpjsjj1zgavfb0l5hr8p1xmw0k-vulkan-loader-1.1.82.0
/nix/store/naggjggp6k4pndhjvf62gjbin9ffqysh-vulkan-validation-layers-1.1.82.0
/nix/store/slh4ljsgx3hjsvf76kxwd81fjsavrvhs-spirv-tools-2018-07-04
/nix/store/49h8sa1k7zgn44q3awsf7mjp6xsxfnc5-vulkan-headers-1.1.82.0
```

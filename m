From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 1.5.0 -> 1.8.0
Date: Thu, 17 May 2018 21:25:44 +0000
Message-ID: <40689.c390017146@nixpkgs.nixlore.dev>
In-Reply-To: <40689@nixpkgs.nixlore.dev>
References: <40689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40689#issuecomment-390017146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40689&attempt_id=cbd7bd7f-3897-4e44-8498-34724546cc67)

Attempted: python36Packages.tensorflow, python27Packages.tensorflow

The following builds were skipped because they don't evaluate on x86_64-linux: python36Packages.tensorflowWithCuda, python27Packages.tensorflowWithCuda

Partial log (click to expand)
```
Building: no action
WARNING: /build/output/external/grpc/WORKSPACE:1: Workspace name in /build/output/external/grpc/WORKSPACE (@com_github_grpc_grpc) does not match the name given in the repository's definition (@grpc); this will cause a build error in future versions
Building: no action
Building: no action
Building: no action
installing
fixed-output derivation produced path '/nix/store/jbf3q0c1slc4nv5cl19a3m3pkwl3lcnb-tensorflow-build-1.8.0-deps' with sha256 hash '1n0iz90pl0dcqbl8fscx3hfsxmxbph4xjq42nnyx453vsvxrfna2' instead of the expected hash '1fczzfhcg1va18rdmj9zgc11ah619pl8bny6hw51c51kbxr9fskc'
cannot build derivation '/nix/store/xg4dj9hg4zzwc8a17n06vimzp0v4z77f-tensorflow-build-1.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nnim8qqg0zpy17463gj7plspp88x7v2r-python3.6-tensorflow-1.8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cxxgv4nrvnz4102l2vynmiimrr0lnv1k-python2.7-tensorflow-1.8.0.drv', '/nix/store/nnim8qqg0zpy17463gj7plspp88x7v2r-python3.6-tensorflow-1.8.0.drv' failed
```

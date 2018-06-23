From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] llvmPackages_{38,39}: musl compat, minor cleanup
Date: Sat, 23 Jun 2018 18:39:37 +0000
Message-ID: <42452.c399699854@nixpkgs.nixlore.dev>
In-Reply-To: <42452@nixpkgs.nixlore.dev>
References: <42452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42452#issuecomment-399699854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42452&attempt_id=af1c3c3d-f36b-4464-bd45-fac0f3ffcf8f)

Attempted: clang_38, clang_39, llvm_38, llvm_39, llvm_4

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znayzw0hsmdr5qgds9z8ggdwvfafdbb3-clang-wrapper-3.8.1
patching script interpreter paths in /nix/store/znayzw0hsmdr5qgds9z8ggdwvfafdbb3-clang-wrapper-3.8.1
checking for references to /build in /nix/store/znayzw0hsmdr5qgds9z8ggdwvfafdbb3-clang-wrapper-3.8.1...
/nix/store/znayzw0hsmdr5qgds9z8ggdwvfafdbb3-clang-wrapper-3.8.1
/nix/store/nzsfsbnn6ilyxfprq587pqncw7r53m4q-clang-wrapper-3.9.1
/nix/store/ijnfv6wrrpzmj8fffxdn0ff6rhsh5qdr-llvm-3.8.1
/nix/store/gf59y603jpc05rmyr9vg5wm8fi4aibdz-llvm-3.9.1
/nix/store/a83nrj2ra2aj4pvc2551v4cdscwxphv8-llvm-4.0.1
```

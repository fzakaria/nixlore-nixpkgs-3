From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.vulkan: Fix dependency for vulkan
Date: Fri, 20 Apr 2018 15:54:46 +0000
Message-ID: <39163.c383140769@nixpkgs.nixlore.dev>
In-Reply-To: <39163@nixpkgs.nixlore.dev>
References: <39163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39163#issuecomment-383140769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39163&attempt_id=951bc1f1-f9f1-4378-9075-641b0d213c34)

Attempted: haskellPackages.vulkan

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ix834xfv0hpjs315jpzqgdnbl2my23ci-vulkan-2.0.0.0/lib
patching script interpreter paths in /nix/store/ix834xfv0hpjs315jpzqgdnbl2my23ci-vulkan-2.0.0.0
checking for references to /build in /nix/store/ix834xfv0hpjs315jpzqgdnbl2my23ci-vulkan-2.0.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/lxr6nqbl7y18hdiis4psgpf0s3vpnr1s-vulkan-2.0.0.0-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lxr6nqbl7y18hdiis4psgpf0s3vpnr1s-vulkan-2.0.0.0-doc
checking for references to /build in /nix/store/lxr6nqbl7y18hdiis4psgpf0s3vpnr1s-vulkan-2.0.0.0-doc...
/nix/store/ix834xfv0hpjs315jpzqgdnbl2my23ci-vulkan-2.0.0.0
```

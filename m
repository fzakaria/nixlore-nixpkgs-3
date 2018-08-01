From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.core_kernel: 0.11.0 -> 0.11.1
Date: Wed, 01 Aug 2018 10:03:22 +0000
Message-ID: <44289.c409522640@nixpkgs.nixlore.dev>
In-Reply-To: <44289@nixpkgs.nixlore.dev>
References: <44289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44289#issuecomment-409522640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44289&attempt_id=0a533d16-1f2f-4ca9-b24e-0c10e8a4679f)

Attempted: ocamlPackages.core_kernel

Partial log (click to expand)
```
      ocamlc src/version_util_fallback_stubs.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
installing
Processing file core_kernel.install as core_kernel.
post-installation fixup
moving /nix/store/n9qxiz3rlr72csprg8jksiyyyv8gvpl7-ocaml4.05.0-core_kernel-0.11.1/doc to /nix/store/n9qxiz3rlr72csprg8jksiyyyv8gvpl7-ocaml4.05.0-core_kernel-0.11.1/share/doc
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9qxiz3rlr72csprg8jksiyyyv8gvpl7-ocaml4.05.0-core_kernel-0.11.1/lib
patching script interpreter paths in /nix/store/n9qxiz3rlr72csprg8jksiyyyv8gvpl7-ocaml4.05.0-core_kernel-0.11.1
/nix/store/n9qxiz3rlr72csprg8jksiyyyv8gvpl7-ocaml4.05.0-core_kernel-0.11.1
```

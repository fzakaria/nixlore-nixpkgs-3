From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Tue, 13 Mar 2018 13:15:36 +0000
Message-ID: <36806.c372661070@nixpkgs.nixlore.dev>
In-Reply-To: <36806@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#issuecomment-372661070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36806&attempt_id=b5a3995b-3cec-4a82-8a9d-e2397bb5edb7)

Attempted: conan

Partial log (click to expand)
```
/tmp/nix-build-conan-1.1.1.drv-0/conan-1.1.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1/lib  /nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1/bin 
patching script interpreter paths in /nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1
checking for references to /tmp/nix-build-conan-1.1.1.drv-0 in /nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1...
wrapping `/nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1/bin/conan_server'...
wrapping `/nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1/bin/conan_build_info'...
wrapping `/nix/store/1186502jrg3n16zpp4mjzidgi2bf8hsl-conan-1.1.1/bin/conan'...
```

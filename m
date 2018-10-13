From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-{headers,loader}: lock revs, update sha256 after bump
Date: Sat, 13 Oct 2018 18:16:31 +0000
Message-ID: <48329.c429563685@nixpkgs.nixlore.dev>
In-Reply-To: <48329@nixpkgs.nixlore.dev>
References: <48329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48329#issuecomment-429563685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48329&attempt_id=5e134969-7e9d-4bc0-b358-1a1c48f59e05)

Attempted: vulkan-headers, vulkan-loader

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wsm764a94ka8dzx8snp39zn47idmf9ph-vulkan-loader-1.1.85/lib
patching script interpreter paths in /nix/store/wsm764a94ka8dzx8snp39zn47idmf9ph-vulkan-loader-1.1.85
checking for references to /build in /nix/store/wsm764a94ka8dzx8snp39zn47idmf9ph-vulkan-loader-1.1.85...
shrinking RPATHs of ELF executables and libraries in /nix/store/6hi36f5fs65zjgzh70qpw23s6gradjrf-vulkan-loader-1.1.85-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hi36f5fs65zjgzh70qpw23s6gradjrf-vulkan-loader-1.1.85-dev/lib
patching script interpreter paths in /nix/store/6hi36f5fs65zjgzh70qpw23s6gradjrf-vulkan-loader-1.1.85-dev
checking for references to /build in /nix/store/6hi36f5fs65zjgzh70qpw23s6gradjrf-vulkan-loader-1.1.85-dev...
/nix/store/ym5bkj9xmd322vjalllfhxibc5bvkhsl-vulkan-headers-1.1.85
/nix/store/wsm764a94ka8dzx8snp39zn47idmf9ph-vulkan-loader-1.1.85
```

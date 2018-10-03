From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: 0.5.1 -> 0.6.1
Date: Wed, 03 Oct 2018 11:06:28 +0000
Message-ID: <47731.c426597126@nixpkgs.nixlore.dev>
In-Reply-To: <47731@nixpkgs.nixlore.dev>
References: <47731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47731#issuecomment-426597126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47731&attempt_id=fb9658bd-2a58-41bb-9b7b-6537ed3f3b9e)

Attempted: kubectx

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx/bin
patching script interpreter paths in /nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx
/nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx/bin/.kubens-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx/bin/.kubectx-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx...
/nix/store/dvvipv43dypqrac4i57m0m7bv9857p42-kubectx
```

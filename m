From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.7.0 -> 6.8.0
Date: Thu, 11 Oct 2018 10:55:43 +0000
Message-ID: <47736.c428911646@nixpkgs.nixlore.dev>
In-Reply-To: <47736@nixpkgs.nixlore.dev>
References: <47736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47736#issuecomment-428911646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47736&attempt_id=2d8ab46f-02ed-45cf-b8a1-0bc1730d1557)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0/lib  /nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0/bin
patching script interpreter paths in /nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0
/nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0...
/nix/store/wpc67x1aiwgixdrg9qffpck0y8zds0f0-pmd-6.8.0
```

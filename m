From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.14.6 -> 0.16.5
Date: Tue, 14 Aug 2018 18:10:20 +0000
Message-ID: <45031.c412965159@nixpkgs.nixlore.dev>
In-Reply-To: <45031@nixpkgs.nixlore.dev>
References: <45031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45031#issuecomment-412965159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45031&attempt_id=6fa2bca6-88df-424e-8306-629650b87dec)

Attempted: terragrunt

Partial log (click to expand)
```
github.com/gruntwork-io/terragrunt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/80i303l97g4xpy41qza20svmfhx03b7x-terragrunt-0.16.5-bin
shrinking /nix/store/80i303l97g4xpy41qza20svmfhx03b7x-terragrunt-0.16.5-bin/bin/.terragrunt-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80i303l97g4xpy41qza20svmfhx03b7x-terragrunt-0.16.5-bin/bin
patching script interpreter paths in /nix/store/80i303l97g4xpy41qza20svmfhx03b7x-terragrunt-0.16.5-bin
checking for references to /build in /nix/store/80i303l97g4xpy41qza20svmfhx03b7x-terragrunt-0.16.5-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
```

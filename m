From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.5 -> 0.16.6
Date: Thu, 16 Aug 2018 07:28:04 +0000
Message-ID: <45092.c413452296@nixpkgs.nixlore.dev>
In-Reply-To: <45092@nixpkgs.nixlore.dev>
References: <45092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45092#issuecomment-413452296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45092&attempt_id=de42d93f-2f2a-4afb-95e1-ae3d3fee3f59)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin
shrinking /nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin/bin/.terragrunt-wrapped
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin/bin
patching script interpreter paths in /nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin
checking for references to /build in /nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/rh3bn4fx2w8db0q3fv25p526hhb8alzn-terragrunt-0.16.6-bin
```

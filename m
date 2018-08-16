From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.5 -> 0.16.6
Date: Thu, 16 Aug 2018 07:33:16 +0000
Message-ID: <45092.c413453506@nixpkgs.nixlore.dev>
In-Reply-To: <45092@nixpkgs.nixlore.dev>
References: <45092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45092#issuecomment-413453506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45092&attempt_id=827ad714-df0c-40ba-90d3-6dd1b9801ed1)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin
shrinking /nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin/bin/.terragrunt-wrapped
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin/bin
patching script interpreter paths in /nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin
checking for references to /build in /nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/bza7avr152cbw03rhs8sjzlsiapp3sss-terragrunt-0.16.6-bin
```

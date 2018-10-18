From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.6.1 -> 1.9.1
Date: Thu, 18 Oct 2018 09:40:02 +0000
Message-ID: <48645.c430943966@nixpkgs.nixlore.dev>
In-Reply-To: <48645@nixpkgs.nixlore.dev>
References: <48645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48645#issuecomment-430943966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48645&attempt_id=5944e8d3-71e1-4682-9cca-b7af67fb8b5c)

Attempted: hcloud

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin
shrinking /nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin/bin/hcloud
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin/bin
patching script interpreter paths in /nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin
checking for references to /build in /nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/p44qsjhhpwryklhnc674l673gxas46k1-hcloud-1.9.1-bin
```

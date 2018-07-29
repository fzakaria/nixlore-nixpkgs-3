From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.5 -> 2.14.9
Date: Sun, 29 Jul 2018 08:20:45 +0000
Message-ID: <44189.c408660394@nixpkgs.nixlore.dev>
In-Reply-To: <44189@nixpkgs.nixlore.dev>
References: <44189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44189#issuecomment-408660394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44189&attempt_id=a0b2ab5f-8ea9-49c7-85a7-6bcdde1a025e)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9/lib  /nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9/bin
patching script interpreter paths in /nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9
checking for references to /build in /nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9...
wrapping `/nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9/bin/flexget-headless'...
wrapping `/nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9/bin/flexget'...
/nix/store/2f12khridm02hyys171sisv5p7y80szk-FlexGet-2.14.9
```

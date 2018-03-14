From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 20:23:26 +0000
Message-ID: <35557.c373161979@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-373161979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=0dcf21e7-796c-4778-896e-44f1b939784c)

Attempted: flexget

Partial log (click to expand)
```
Installing collected packages: FlexGet
Successfully installed FlexGet-2.13.5
/private/tmp/nix-build-FlexGet-2.13.5.drv-0/FlexGet-2.13.5
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qc7lpywpkhrlbd491ifwj5rxs117fw4n-FlexGet-2.13.5/lib  /nix/store/qc7lpywpkhrlbd491ifwj5rxs117fw4n-FlexGet-2.13.5/bin
patching script interpreter paths in /nix/store/qc7lpywpkhrlbd491ifwj5rxs117fw4n-FlexGet-2.13.5
wrapping `/nix/store/qc7lpywpkhrlbd491ifwj5rxs117fw4n-FlexGet-2.13.5/bin/flexget-headless'...
wrapping `/nix/store/qc7lpywpkhrlbd491ifwj5rxs117fw4n-FlexGet-2.13.5/bin/flexget'...
```

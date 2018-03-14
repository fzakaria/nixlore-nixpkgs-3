From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 10:15:20 +0000
Message-ID: <35557.c372970231@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-372970231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=858e3111-0c8a-48db-a9ee-0a386f0a3cb4)

Attempted: flexget

Partial log (click to expand)
```
Installing collected packages: FlexGet
Successfully installed FlexGet-2.13.0
/private/tmp/nix-build-FlexGet-2.13.0.drv-0/FlexGet-2.13.0
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/326ymbl0syl93vkjxgvfi2bw9ihvzswx-FlexGet-2.13.0/lib  /nix/store/326ymbl0syl93vkjxgvfi2bw9ihvzswx-FlexGet-2.13.0/bin
patching script interpreter paths in /nix/store/326ymbl0syl93vkjxgvfi2bw9ihvzswx-FlexGet-2.13.0
wrapping `/nix/store/326ymbl0syl93vkjxgvfi2bw9ihvzswx-FlexGet-2.13.0/bin/flexget-headless'...
wrapping `/nix/store/326ymbl0syl93vkjxgvfi2bw9ihvzswx-FlexGet-2.13.0/bin/flexget'...
```

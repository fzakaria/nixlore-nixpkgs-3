From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 19 Dec 2020 18:53:54 +0000
Message-ID: <19231.c748511364@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-748511364
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly still not working @rnhmjoj, I get this error:
```
error: attribute 'overrideScope'' missing, at /nix/store/csgakpb8wgymlj3a4374347hkg23qa01-nixos-20.09.2161.214e71a78a9/nixos/pkgs/top-level/static.nix:286:10
(use '--show-trace' to show detailed location information)
building Nix...
error: attribute 'overrideScope'' missing, at /nix/store/csgakpb8wgymlj3a4374347hkg23qa01-nixos-20.09.2161.214e71a78a9/nixos/pkgs/top-level/static.nix:286:10
(use '--show-trace' to show detailed location information)
building the system configuration...
error: anonymous function at /nix/store/csgakpb8wgymlj3a4374347hkg23qa01-nixos-20.09.2161.214e71a78a9/nixos/pkgs/os-specific/linux/amdgpu-pro/default.nix:1:1 called without required argument 'libxcb', at /nix/store/csgakpb8wgymlj3a4374347hkg23qa01-nixos-20.09.2161.214e71a78a9/nixos/lib/customisation.nix:69:16
(use '--show-trace' to show detailed location information)
```

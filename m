From: "RyzeNGrind" <RyzeNGrind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove types.string
Date: Fri, 11 Aug 2023 18:55:51 +0000
Message-ID: <16750.c1675227988@nixpkgs.nixlore.dev>
In-Reply-To: <16750@nixpkgs.nixlore.dev>
References: <16750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16750#issuecomment-1675227988
X-GitHub-Login: RyzeNGrind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi any updates on removing the types.string deprecation error? I am just now getting into Nix and NIxOS ecosystem and I cannot rebuild my configuration due to multiple module/nixpkg references coming from this deprecated type error. Kindly advise. 

```
[nixos@shogun:/mnt/c/Users/$USER/WSL]$ sudo nixos-rebuild switch --flake /etc/nixos#
building the system configuration...
error: The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.
(use '--show-trace' to show detailed location information)
```

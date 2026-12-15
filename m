From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Tue, 15 Dec 2026 17:22:35 +0000
Message-ID: <594930.rc4933697208@nixpkgs.nixlore.dev>
In-Reply-To: <594930.rc4746481059@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.rc4746481059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4933697208
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215172235.mcBF5DXinm2ss09D13jhUgVTga4pkqNBtKMbKKg-1tA@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>      hatchling
>      hatch-vcs
>    ];
>  
> -  dependencies = [
> +  propagatedBuildInputs = [
> +    aiohttp
>      ghome-foyer-api

version 3.1.0 of ghome-foyer-api recently landed in nixpkgs: https://github.com/NixOS/nixpkgs/pull/575199

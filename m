From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: Allow specifying extraSources
Date: Thu, 19 Mar 2020 03:28:13 +0000
Message-ID: <81557.rc394770629@nixpkgs.nixlore.dev>
In-Reply-To: <81557.patch.34dd64b0cc14@nixpkgs.nixlore.dev>
References: <81557@nixpkgs.nixlore.dev> <81557.patch.34dd64b0cc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81557#discussion_r394770629
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -163,6 +164,19 @@ in
>          '';
>        };
>  
> +      nixos.extraSources = mkOption {

I suggest the renaming `extraSources` -> `extraModuleSources` for clarity

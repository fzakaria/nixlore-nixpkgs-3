From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Tue, 15 Dec 2026 17:23:11 +0000
Message-ID: <594930.rc4933706408@nixpkgs.nixlore.dev>
In-Reply-To: <594930.rc4746491585@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.rc4746491585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4933706408
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215172311._4gnocufyXtorHMALRMC7mcyCuOIYH5fGdrTKaeBVgU@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>      "glocaltokens.scanner"
>    ];
>  
>    meta = {
>      description = "Library to extract google home devices local authentication tokens from google servers";
>      homepage = "https://github.com/leikoilja/glocaltokens";
> -    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
> +    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/v${finalAttrs.version}";

thx. I will keep that in mind when creating the separate PR to address finalAttrs.

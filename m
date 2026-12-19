From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Sat, 19 Dec 2026 17:23:08 +0000
Message-ID: <604323.rc4989019435@nixpkgs.nixlore.dev>
In-Reply-To: <604323.rc4982364824@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev> <604323.rc4982364824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#discussion_r4989019435
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -3,42 +3,55 @@
> [...]
>    src = fetchFromCodeberg {
>      owner = "kubkon";
>      repo = "bold";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-9qq0RIeplv/Y/6ilr6Nv+DAT8xx3e2SoDugCckxXw+M=";
> +    rev = "ec7fd579c1c92a49cd1bd94da9081e9b8b24e2f4";
> +    hash = "sha256-PJtWK2xHdrVHcW/KFlDIu+7SMNLee1cx8XoVg9TmQzo=";
> +    postFetch = ''

ah, i didn't realize that quirk of zon2nix. looks much better now though, thank you <3

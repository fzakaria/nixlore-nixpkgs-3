From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: use devel version with slog fix
Date: Tue, 27 Feb 2018 00:16:40 +0000
Message-ID: <35507.rc170779585@nixpkgs.nixlore.dev>
In-Reply-To: <35507.rc170773610@nixpkgs.nixlore.dev>
References: <35507@nixpkgs.nixlore.dev> <35507.rc170773610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35507#discussion_r170779585
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,20 +1,24 @@
> [...]
>  , rustPlatform
>  }:
>  
>  with rustPlatform; 
>  
>  buildRustPackage rec {
> -  version = "0.19.1";
> +  version = "0.19.x-devel";

force pushed :fire:

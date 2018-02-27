From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: use devel version with slog fix
Date: Tue, 27 Feb 2018 22:14:55 +0000
Message-ID: <35507.rc171085027@nixpkgs.nixlore.dev>
In-Reply-To: <35507.patch.f679e7fa9041@nixpkgs.nixlore.dev>
References: <35507@nixpkgs.nixlore.dev> <35507.patch.f679e7fa9041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35507#discussion_r171085027
X-GitHub-Login: jraygauthier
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
> +  version = "0.19-unstable-2018-02-24";

`version = "unstable-2018-02-24";`

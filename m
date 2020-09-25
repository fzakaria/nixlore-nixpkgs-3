From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: init at 0.8.127
Date: Fri, 25 Sep 2020 14:03:08 +0000
Message-ID: <75395.rc495009737@nixpkgs.nixlore.dev>
In-Reply-To: <75395.rc494710181@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev> <75395.rc494710181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395#discussion_r495009737
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +, gnum4
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "scryer-prolog";
> +  version = "0.8.117-dev";

Done.

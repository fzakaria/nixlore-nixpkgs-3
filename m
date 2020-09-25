From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: init at 0.8.127
Date: Fri, 25 Sep 2020 02:23:58 +0000
Message-ID: <75395.rc494710181@nixpkgs.nixlore.dev>
In-Reply-To: <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev> <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395#discussion_r494710181
X-GitHub-Login: ryantm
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

Can we use the `v0.8.127` tag instead of this dev release? We prefer to have tagged releases in nixpkgs.

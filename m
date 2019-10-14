From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 14 Oct 2019 05:04:08 +0000
Message-ID: <60788.rc334327035@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319899859@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319899859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r334327035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +let
> +  # until submodules support gets merged
> +  bundix_with_submodules = bundix.overrideAttrs (attrs: {
> +    src = fetchFromGitHub {
> +      owner = "petabyteboy";
> +      repo = "bundix";
> +      rev = "feature/submodules";

gone

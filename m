From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Wed, 01 May 2019 18:40:06 +0000
Message-ID: <60436.rc280170113@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc279956531@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc279956531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r280170113
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +in {
> +
> +  options.services.tiddlywiki = {
> +
> +    enable = mkEnableOption "TiddlyWiki nodejs server";
> +
> +    package = mkOption {

it is not essential, removed

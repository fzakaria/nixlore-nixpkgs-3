From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Sun, 07 Jul 2019 11:41:03 +0000
Message-ID: <60436.rc300862538@nixpkgs.nixlore.dev>
In-Reply-To: <60436.rc300846070@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.rc300846070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r300862538
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +in {
> +
> +  options.services.tiddlywiki = {
> +
> +    enable = mkEnableOption "TiddlyWiki nodejs server";
> +
> +    wikipath = mkOption {

renamed

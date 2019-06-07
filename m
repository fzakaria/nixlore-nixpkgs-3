From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Fri, 07 Jun 2019 21:27:04 +0000
Message-ID: <62744.rc291760147@nixpkgs.nixlore.dev>
In-Reply-To: <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev> <62744.patch.699d695ec937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#discussion_r291760147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-discord.nix b/nixos/modules/services/misc/matrix-appservice-discord.nix
> @@ -0,0 +1,118 @@
> [...]
> +  dataDir = "/var/lib/matrix-appservice-discord";
> +in {
> +  options = {
> +    services.matrix-appservice-discord = {
> +      enable = mkEnableOption "a bridge between Matrix and Discord";
> +
> +      port = mkOption {
> +        type = types.int;

`types.port`

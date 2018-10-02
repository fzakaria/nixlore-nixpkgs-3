From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/roundcube: add roundcube module
Date: Tue, 02 Oct 2018 13:21:04 +0000
Message-ID: <47655.rc221946984@nixpkgs.nixlore.dev>
In-Reply-To: <47655.rc221897598@nixpkgs.nixlore.dev>
References: <47655@nixpkgs.nixlore.dev> <47655.rc221897598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47655#discussion_r221946984
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,75 @@
> [...]
> +in
> +{
> +  options.services.roundcube = {
> +    enable = mkEnableOption "Roundcube";
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = 127.0.0.1;

So it's better to use `::` ? How can I enable both ?

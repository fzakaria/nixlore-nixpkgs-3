From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Mon, 30 Apr 2018 09:24:05 +0000
Message-ID: <39358.rc184942502@nixpkgs.nixlore.dev>
In-Reply-To: <39358.rc184515048@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.rc184515048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r184942502
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      ciphers = mkOption {
> +        type = types.str;
> +        default = "EECDH+AESGCM:EDH+AESGCM:AES256+EECDH:AES256+EDH";
> +        description = "The list of ciphers to use";
> +      };
> +
> +      frontend = mkOption {
> +        type = types.either types.str (types.listOf types.str);

What do you want to change here?

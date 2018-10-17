From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 17 Oct 2018 23:49:24 +0000
Message-ID: <48637.rc226130311@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226130311
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,228 @@
> [...]
> +    services.gsignond = {
> +      enable = true;
> +      withPlugins = with pkgs.gsignondPlugins; [ lastfm mail oauth ];
> +    };
> +
> +    fonts.fonts = with pkgs; [ opensans-ttf roboto-mono ];
> +    fonts.fontconfig.defaultFonts = {
> +        monospace = [ "Roboto Mono" ];

Indentation mismatch.

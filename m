From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 13:05:16 +0000
Message-ID: <53416.rc251235562@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245868845@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245868845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235562
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +      email_config = mkOption {
> +        type = types.str;
> +        default = "consolemail://";
> +        description = ''
> +          Configure email sending using this variale
> +          By default, funkwhale will output emails sent to stdout
> +          here are a few examples for this setting
> +          consolemail://         # output emails to console (the default)

thanks. fixed

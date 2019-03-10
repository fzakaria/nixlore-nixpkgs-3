From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Sun, 10 Mar 2019 00:38:27 +0000
Message-ID: <54863.rc264019547@nixpkgs.nixlore.dev>
In-Reply-To: <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev> <54863.patch.1ca9d06e4177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#discussion_r264019547
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallabag.nix b/nixos/modules/services/web-apps/wallabag.nix
> @@ -0,0 +1,190 @@
> [...]
> +          catch_workers_output = 1
> +        '';
> +        description = ''
> +          Options for wallabag's PHP pool. See the documentation on <literal>php-fpm.conf</literal> for details on configuration directives.
> +        '';
> +      };
> +
> +      conf = mkOption {

This might deserve an `example`, or at least a link to wallabag's docs in the description.

From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Mon, 08 Oct 2018 21:49:17 +0000
Message-ID: <48049.rc223506613@nixpkgs.nixlore.dev>
In-Reply-To: <48049.rc223444578@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.rc223444578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r223506613
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    extraConfig = mkOption {
> +      type = types.str;
> +      default = ''
> +        <?php
> +
> +        $config = array();
> +        $config['db_dsnw'] = 'pgsql://roundcube:pass@localhost/roundcubemail';

Yes, I would have like to do this later but I can think about it

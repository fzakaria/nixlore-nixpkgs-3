From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 10 Oct 2018 18:07:52 +0000
Message-ID: <48049.rc224184445@nixpkgs.nixlore.dev>
In-Reply-To: <48049.rc223444578@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.rc223444578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r224184445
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

But Can I have help on the test file ?

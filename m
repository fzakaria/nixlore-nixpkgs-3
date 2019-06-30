From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: write config to additional config file
Date: Sun, 30 Jun 2019 14:14:08 +0000
Message-ID: <63900.rc298836260@nixpkgs.nixlore.dev>
In-Reply-To: <63900.patch.3944aa051ca5@nixpkgs.nixlore.dev>
References: <63900@nixpkgs.nixlore.dev> <63900.patch.3944aa051ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63900#discussion_r298836260
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -63,17 +65,22 @@
>     are used internally to configure an HTTP server using
>     <literal><link xlink:href="https://php-fpm.org/">PHP-FPM</link></literal>
>     and <literal>nginx</literal>. The <literal>config</literal> attribute set is
> -   used for the <literal>config.php</literal> which is used for the
> -   application's configuration. <emphasis>Beware: this isn't entirely pure
> -   since the config is modified by the application's runtime!</emphasis>
> +   used by the imperative installer and all values are written to an additional file

One can still install nextcloud imperatively?

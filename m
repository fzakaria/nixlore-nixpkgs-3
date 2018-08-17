From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 17:56:41 +0000
Message-ID: <43133.rc210986925@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.518e7eb8c22e@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.518e7eb8c22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r210986925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/mail.nix b/pkgs/development/libraries/gsignond/plugins/mail.nix
> @@ -0,0 +1,38 @@
> [...]
> +    glib
> +    gsignond
> +  ];
> +
> +  PKG_CONFIG_GSIGNOND_GPLUGINSDIR = "lib/gsignond/gplugins";
> +
> +  meta = with stdenv.lib; {
> +    description = "Plugin for the Accounts-SSO gSignOn  daemon that handles the E-Mail credentials.";

double space

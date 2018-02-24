From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.opus: init at 0.8
Date: Sat, 24 Feb 2018 00:02:11 +0000
Message-ID: <35428.rc170397265@nixpkgs.nixlore.dev>
In-Reply-To: <35428.patch.2cb88c524b9f@nixpkgs.nixlore.dev>
References: <35428@nixpkgs.nixlore.dev> <35428.patch.2cb88c524b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35428#discussion_r170397265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -49,6 +49,7 @@ mapAliases (rec {
>    cupsBjnp = cups-bjnp; # added 2016-01-02
>    cups_filters = cups-filters; # added 2016-08
>    cv = progress; # added 2015-09-06
> +  deadbeef-mpris2-plugin = deadbeefPlugins.mpris2; # added on 2018-02-23

Hmm, preposition.

From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages: add php packages
Date: Wed, 15 May 2019 17:52:01 +0000
Message-ID: <61466.rc284377400@nixpkgs.nixlore.dev>
In-Reply-To: <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
References: <61466@nixpkgs.nixlore.dev> <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61466#discussion_r284377400
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -380,6 +391,59 @@ let
> [...]
> +
> +    meta = with pkgs.lib; {
> +      description = "PHP extension for Pinba";
> +      longDescription = ''
> +        Pinba is a MySQL storage engine that acts as a realtime monitoring and
> +        statistics server for PHP using MySQL as a read-only interface.
> +      '';
> +      homepage = https://github.com/tony2001/pinba_extension;

Should be: `homepage = "http://pinba.org/";`

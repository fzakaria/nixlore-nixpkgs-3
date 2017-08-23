From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grammalecte: 0.5.17.2 -> 0.5.18
Date: Wed, 23 Aug 2017 19:26:59 +0000
Message-ID: <28510.rc134847778@nixpkgs.nixlore.dev>
In-Reply-To: <28510.patch.96b1120b13ab@nixpkgs.nixlore.dev>
References: <28510@nixpkgs.nixlore.dev> <28510.patch.96b1120b13ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28510#discussion_r134847778
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
> @@ -31,7 +30,7 @@ buildPythonPackage rec {
>  
>    meta = {
>      description = "Grammalecte is an open source grammar checker for the French language";
> -    homepage = https://dicollecte.org/grammalecte/;
> +    homepage = "https://dicollecte.org/grammalecte/";

Note that quoting urls like this is unnecessary

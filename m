From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: Fix php pcre by using external lib
Date: Sun, 12 Nov 2017 12:05:26 +0000
Message-ID: <31526.rc150408308@nixpkgs.nixlore.dev>
In-Reply-To: <31526.patch.7e17685d094a@nixpkgs.nixlore.dev>
References: <31526@nixpkgs.nixlore.dev> <31526.patch.7e17685d094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31526#discussion_r150408308
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -91,6 +91,12 @@ let
>            configureFlags = [ "--enable-pcntl" ];
>          };
>  
> +        # pcre functionality is tested in nixos/tests/php-pcre.nix

It will be more noticeable to say at the top of the file that there is nixos php test available.

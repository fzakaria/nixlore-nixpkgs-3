From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: add openssl license
Date: Mon, 24 Jun 2019 08:34:25 +0000
Message-ID: <63721.rc296608780@nixpkgs.nixlore.dev>
In-Reply-To: <63721.patch.4099a9ad3866@nixpkgs.nixlore.dev>
References: <63721@nixpkgs.nixlore.dev> <63721.patch.4099a9ad3866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63721#discussion_r296608780
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
> @@ -39,7 +39,7 @@ let
>      meta = with lib; {
>        description = "Free TLS/SSL implementation";
>        homepage    = "https://www.libressl.org";
> -      license = with licenses; [ publicDomain bsdOriginal bsd0 bsd3 gpl3 isc ];
> +      license = with licenses; [ publicDomain bsdOriginal bsd0 bsd3 gpl3 isc openssl ];

Where are `bsdOriginal bsd0 bsd3 gpl3` coming from?

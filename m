From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Wed, 28 Jun 2017 14:59:20 +0000
Message-ID: <26896.rc124565221@nixpkgs.nixlore.dev>
In-Reply-To: <26896.patch.75dc2fddff23@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev> <26896.patch.75dc2fddff23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#discussion_r124565221
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
> @@ -55,5 +55,6 @@ self: super: {
>    # https://github.com/thoughtbot/yesod-auth-oauth2/pull/77
>    yesod-auth-oauth2 = doJailbreak super.yesod-auth-oauth2;
>  
> -
> +  # Newer version require ghc 8.2

Please write proper English.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet: support GPG-encrypted wallets
Date: Wed, 08 Mar 2017 02:01:19 +0000
Message-ID: <23622.rc104828794@nixpkgs.nixlore.dev>
In-Reply-To: <23622.rc104814166@nixpkgs.nixlore.dev>
References: <23622@nixpkgs.nixlore.dev> <23622.rc104814166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23622#discussion_r104828794
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -9,11 +9,13 @@ let
>    gpgProgram = if useGnupg1 then "gpg" else "gpg2";
>  in
>  stdenv.mkDerivation rec {
> -  name = "gpgme-1.8.0";
> +  name = "gpgme-1.7.1";

cc @Fuuzetsu as the listed gpgme maintainer

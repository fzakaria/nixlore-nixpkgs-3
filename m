From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trezord: 2.0.12 -> 2.0.19 and nixos/trezord: revised and updated udev rules
Date: Fri, 14 Sep 2018 18:46:01 +0000
Message-ID: <46658.rc217808445@nixpkgs.nixlore.dev>
In-Reply-To: <46658.rc217771008@nixpkgs.nixlore.dev>
References: <46658@nixpkgs.nixlore.dev> <46658.rc217771008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46658#discussion_r217808445
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -13,14 +13,14 @@ buildGoPackage rec {
> [...]
>    meta = with stdenv.lib; {
>      description = "TREZOR Communication Daemon aka TREZOR Bridge";
> -    homepage = https://mytrezor.com;
> -    license = licenses.gpl3;
> -    maintainers = with stdenv.lib.maintainers; [ canndrew jb55 ];
> +    homepage = https://trezor.io;
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ canndrew jb55 "1000101"];

Technically speaking, your `maintainers` entry can be different from your github username (I am an example)

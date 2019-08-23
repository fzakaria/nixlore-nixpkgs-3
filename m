From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ofono: various improvements
Date: Fri, 23 Aug 2019 17:48:09 +0000
Message-ID: <67358.rc317237436@nixpkgs.nixlore.dev>
In-Reply-To: <67358.rc317227159@nixpkgs.nixlore.dev>
References: <67358@nixpkgs.nixlore.dev> <67358.rc317227159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67358#discussion_r317237436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -37,7 +41,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> -    "--with-dbusconfdir=${placeholder ''out''}/etc/dbus-1/system.d"

I would suspect https://github.com/NixOS/nixpkgs/commit/300c9a6c3d73cb486fca6385271acc2cd341ed51

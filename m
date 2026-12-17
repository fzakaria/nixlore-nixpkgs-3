From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 13:10:51 +0000
Message-ID: <603642.rc4962642666@nixpkgs.nixlore.dev>
In-Reply-To: <603642.rc4961776741@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.rc4961776741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4962642666
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-gtk/package.nix b/pkgs/by-name/gn/gnunet-gtk/package.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = gnunet.meta // {
>      description = "GNUnet GTK User Interface";
> -    homepage = "https://git-www.taler.net/gnunet-gtk.git";
> +    homepage = "https://git.taler.net/gnunet/gnunet-gtk";

Huh. I assumed it'd be there since it's related to gnunet, but you're right.

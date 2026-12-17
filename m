From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 13:17:30 +0000
Message-ID: <603642.rc4962725034@nixpkgs.nixlore.dev>
In-Reply-To: <603642.rc4961776741@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.rc4961776741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4962725034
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

Guess the best solution is the easiest. I've set it to `https://gnunet.org` since that's what the [upstream recipes](https://git.taler.net/gnunet/gnunet/file/contrib/packages/alpine/gnunet-gtk/APKBUILD.html) do.

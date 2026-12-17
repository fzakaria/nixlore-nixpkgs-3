From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 11:59:42 +0000
Message-ID: <603642.rc4961776741@nixpkgs.nixlore.dev>
In-Reply-To: <603642.patch.be787ec9d97c@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev> <603642.patch.be787ec9d97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642#discussion_r4961776741
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217115942.qcHeILHT1r_v5RmsefsZYRqxdfXe3bDr0WoFpYzNlXM@z>

> diff --git a/pkgs/by-name/gn/gnunet-gtk/package.nix b/pkgs/by-name/gn/gnunet-gtk/package.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = gnunet.meta // {
>      description = "GNUnet GTK User Interface";
> -    homepage = "https://git-www.taler.net/gnunet-gtk.git";
> +    homepage = "https://git.taler.net/gnunet/gnunet-gtk";

I get a 404 for this URL

From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fpm2: init at 0.79
Date: Thu, 20 Oct 2016 13:40:27 +0000
Message-ID: <19719.rc84284132@nixpkgs.nixlore.dev>
In-Reply-To: <19719.patch.3b96bfd1c68f@nixpkgs.nixlore.dev>
References: <19719@nixpkgs.nixlore.dev> <19719.patch.3b96bfd1c68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19719#discussion_r84284132
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fpm2/default.nix b/pkgs/tools/security/fpm2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  buildInputs = [ pkgconfig gnupg gtk2 libxml2 intltool ];
> +
> +  meta = {
> +    description = "FPM2 is GTK2 port from Figaro's Password Manager originally developed by John Conneely, with some new enhancements.";
> +    homepage    = http://als.regnet.cz/fpm2/;
> +    license     = licenses.gpl2;
> +    platforms   = platforms.all;

Are you sure this is `platforms.all`?

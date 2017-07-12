From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xautomation: init at 1.09
Date: Wed, 12 Jul 2017 06:03:54 +0000
Message-ID: <27308.rc126870025@nixpkgs.nixlore.dev>
In-Reply-To: <27308.patch.b9dfbeb82816@nixpkgs.nixlore.dev>
References: <27308@nixpkgs.nixlore.dev> <27308.patch.b9dfbeb82816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27308#discussion_r126870025
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xautomation/default.nix b/pkgs/tools/X11/xautomation/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libpng libX11 libXext libXi libXtst ];
> +
> +  meta = {
> +    homepage = https://www.hoopajoo.net/projects/xautomation.html;
> +    description = "Control X from the command line for scripts, and do \"visual scraping\" to find things on the screen";
> +    license = stdenv.lib.licenses.gpl2Plus;
> +    maintainers = with stdenv.lib.maintainers; [viric];

I'm not sure viric wants to be volunteered for maintaining this package — consider putting yourself there instead :)

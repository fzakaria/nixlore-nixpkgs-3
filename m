From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Thu, 12 Dec 2019 10:28:51 +0000
Message-ID: <75494.rc357068765@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r357068765
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "System76 Pop GTK+ Theme";
> +    homepage    = "https://github.com/pop-os/gtk-theme";
> +    license     = with licenses; [ gpl3 lgpl21 cc-by-sa-40 ];
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ elyhaka ];

I think there's an entry in the code style conventions that suggest alignment, but it's not really encouraged and editors can just render text that way without edits.

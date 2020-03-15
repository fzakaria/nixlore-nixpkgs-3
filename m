From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.draw-on-your-screen: init at 6
Date: Sun, 15 Mar 2020 19:29:07 +0000
Message-ID: <81073.rc392704463@nixpkgs.nixlore.dev>
In-Reply-To: <81073.patch.3064aa7525a7@nixpkgs.nixlore.dev>
References: <81073@nixpkgs.nixlore.dev> <81073.patch.3064aa7525a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81073#discussion_r392704463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix b/pkgs/desktops/gnome-3/extensions/draw-on-your-screen/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A drawing extension for GNOME Shell";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ ericdallo ];
> +    platforms = gnome3.gnome-shell.meta.platforms;
> +    homepage = https://framagit.org/abakkk/DrawOnYourScreen;

https://github.com/NixOS/rfcs/pull/45

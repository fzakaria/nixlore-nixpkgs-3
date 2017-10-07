From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-power-manager: init at 1.18.0
Date: Sat, 07 Oct 2017 13:38:00 +0000
Message-ID: <30079.rc143330942@nixpkgs.nixlore.dev>
In-Reply-To: <30079.rc142649729@nixpkgs.nixlore.dev>
References: <30079@nixpkgs.nixlore.dev> <30079.rc142649729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30079#discussion_r143330942
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-power-manager/default.nix b/pkgs/desktops/mate/mate-power-manager/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  configureFlags = [ "--enable-applets" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The MATE Power Manager";
> +    homepage = http://mate-desktop.org;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +  };

Usually the one who adds a package ends up also being the initial maintainer since they've expressed interest in using the package at least for the near future. But either works or you peeps can obviously both be maintainers too. :raised_hands:

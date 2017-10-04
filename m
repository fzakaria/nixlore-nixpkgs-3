From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-power-manager: init at 1.18.0
Date: Wed, 04 Oct 2017 11:57:47 +0000
Message-ID: <30079.rc142649729@nixpkgs.nixlore.dev>
In-Reply-To: <30079.patch.e3675fedc7a2@nixpkgs.nixlore.dev>
References: <30079@nixpkgs.nixlore.dev> <30079.patch.e3675fedc7a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30079#discussion_r142649729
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

A maintainer must be set.

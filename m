From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solarc-gtk-theme: init at 1.0.2
Date: Sat, 23 Mar 2019 11:09:22 +0000
Message-ID: <56773.rc268390993@nixpkgs.nixlore.dev>
In-Reply-To: <56773.rc262008782@nixpkgs.nixlore.dev>
References: <56773@nixpkgs.nixlore.dev> <56773.rc262008782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56773#discussion_r268390993
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/solarc/default.nix b/pkgs/misc/themes/solarc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildPhase = ''
> +    ./autogen.sh --prefix=$out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Solarized version of the Arc theme";
> +    homepage = https://github.com//solarc-gtk-theme;

Good catch!

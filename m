From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rounded-mgenplus: init at 20150602
Date: Sat, 12 May 2018 18:58:20 +0000
Message-ID: <39659.rc187780544@nixpkgs.nixlore.dev>
In-Reply-To: <39659.patch.50f5a417b229@nixpkgs.nixlore.dev>
References: <39659@nixpkgs.nixlore.dev> <39659.patch.50f5a417b229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39659#discussion_r187780544
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/rounded-mgenplus/default.nix b/pkgs/data/fonts/rounded-mgenplus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Japanese font based on Rounded M+ and Noto Sans Japanese";
> +    homepage = http://jikasei.me/font/rounded-mgenplus/;
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ];

Would you like to be a maintainer of this package? If yes, please add yourself to `maintainers/maintainer-list.nix` and to this list.

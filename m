From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twilight: init at 2018-04-19
Date: Sat, 21 Apr 2018 18:10:08 +0000
Message-ID: <39168.rc183215420@nixpkgs.nixlore.dev>
In-Reply-To: <39168.patch.e8c936556dcb@nixpkgs.nixlore.dev>
References: <39168@nixpkgs.nixlore.dev> <39168.patch.e8c936556dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39168#discussion_r183215420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/twilight/default.nix b/pkgs/tools/graphics/twilight/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -Dm755 twilight $out/bin/twilight
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Redo of IRIX twilight backdrop in old school OpenGL";
> +    homepage = src.meta.homepage;
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Do you want to maintain this package? https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer

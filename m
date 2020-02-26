From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: use qt5's mkDerivation
Date: Wed, 26 Feb 2020 01:11:56 +0000
Message-ID: <80982.rc384223721@nixpkgs.nixlore.dev>
In-Reply-To: <80982.rc383576408@nixpkgs.nixlore.dev>
References: <80982@nixpkgs.nixlore.dev> <80982.rc383576408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80982#discussion_r384223721
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
> @@ -1,18 +1,27 @@
> [...]
>      rev = version;
>      sha256 = "15a91bs3wcqhgf76wzigbn10hayg628j84pq4j2vaxar94ak0vk7";
>    };
> +
>    nativeBuildInputs = [ qmake ];
> +
> +  buildInputs = [
> +    qtbase

I prefer to have all lists like to have one item per line. I just forgot to do the above one.

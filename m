From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Thu, 30 Mar 2017 10:10:00 +0000
Message-ID: <24466.rc108888310@nixpkgs.nixlore.dev>
In-Reply-To: <24466.patch.6d961c3b8ff2@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev> <24466.patch.6d961c3b8ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#discussion_r108888310
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/projectlibre/default.nix b/pkgs/applications/misc/projectlibre/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp $resourcesPath/projectlibre.png $out/share/pixmaps
> +    cp -R $resourcesPath/samples/* $out/share/projectlibre/samples
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.projectlibre.com/";
> +    descripton = "Project-Management Software similar to MS-Project";
> +    maintainer = with maintainers; [ mogria ];

Use maintainer.mogria instead as with maintainers is used for more than one maintainers

From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Thu, 30 Mar 2017 14:01:41 +0000
Message-ID: <24466.rc108933862@nixpkgs.nixlore.dev>
In-Reply-To: <24466.rc108888310@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev> <24466.rc108888310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#discussion_r108933862
X-GitHub-Login: mogria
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

should I push another commit or force push to my branch?

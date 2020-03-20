From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Fri, 20 Mar 2020 20:25:43 +0000
Message-ID: <83021.rc395873417@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r395873417
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    GCstar is an application for managing your collections.
> +    It supports many types of collections, including movies, books, games, comics, stamps, coins, and many more.
> +    You can even create your own collection type for whatever unique thing it is that you collect!
> +    Detailed information on each item can be automatically retrieved from the internet and you can store additional data, such as the location or who you've lent it to. You may also search and filter your collections by many criteria.
> +    '';
> +    license = licenses.gpl2;
> +    platforms = platforms.all;
> +    outputsToInstall = [ "out" ];

I think this is unnecessary, as their is only one output.

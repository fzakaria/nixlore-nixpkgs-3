From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 16:34:20 +0000
Message-ID: <83021.rc453779363@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453779363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = "A general purpose collection manager";
> +    longDescription = ''
> +      GCstar is an application for managing your collections.
> +      It supports many types of collections, including movies, books, games, comics, stamps, coins, and many more.
> +      You can even create your own collection type for whatever unique thing it is that you collect!
> +      Detailed information on each item can be automatically retrieved from the internet and you can store additional data, such as the location or who you've lent it to. You may also search and filter your collections by many criteria.
> +    '';
> +    license = licenses.gpl2;

Looks like gpl2Plus: https://gitlab.com/Kerenoc/GCstar/-/blob/dde0f1fbcc3c5b6bd68307ed2c3af0d68ea24bdf/gcstar/lib/gcstar/GCSplash.pm#L11-12

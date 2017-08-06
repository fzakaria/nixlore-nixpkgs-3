From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix some KDE applications
Date: Sun, 06 Aug 2017 09:56:23 +0000
Message-ID: <27931.rc131538978@nixpkgs.nixlore.dev>
In-Reply-To: <27931.rc131524519@nixpkgs.nixlore.dev>
References: <27931@nixpkgs.nixlore.dev> <27931.rc131524519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27931#discussion_r131538978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/gwenview.nix b/pkgs/applications/kde/gwenview.nix
> @@ -17,5 +17,5 @@ mkDerivation {
>      baloo exiv2 kactivities kdelibs4support kio libkdcraw lcms2 libkipi phonon
>      qtimageformats qtsvg qtx11extras
>    ];
> -  propagatedUserEnvPkgs = [ kipi-plugins ];
> +  propagatedUserEnvPkgs = [ kipi-plugins libkipi kinit.bin ];

@FRidh Done, thanks!

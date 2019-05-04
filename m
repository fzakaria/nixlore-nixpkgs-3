From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Sat, 04 May 2019 16:48:29 +0000
Message-ID: <54398.rc280987815@nixpkgs.nixlore.dev>
In-Reply-To: <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.patch.8d495e04c886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280987815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -10,6 +10,10 @@
>  , libXext
>  , libXfixes
>  , ncurses
> +, xorg
> +, libgudev
> +, wavpack
> +, jack2

Jack adds a dependency on Qt through ffado :crying_cat_face:

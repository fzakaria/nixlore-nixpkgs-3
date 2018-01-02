From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome=5Fmplayer:_1.0.4_=E2=86=92_1.0.9?=
Date: Tue, 02 Jan 2018 08:57:26 +0000
Message-ID: <33314.rc159188839@nixpkgs.nixlore.dev>
In-Reply-To: <33314.rc159186457@nixpkgs.nixlore.dev>
References: <33314@nixpkgs.nixlore.dev> <33314.rc159186457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33314#discussion_r159188839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmtk/default.nix b/pkgs/development/libraries/gmtk/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Common functions for gnome-mplayer and gecko-mediaplayer";
> +    homepage = https://sites.google.com/site/kdekorte2/gnomemplayer;
> +    license = licenses.gpl2;
> +    maintainers = gnome_mplayer.meta.maintainers;
> +    platforms = platforms.unix;

this is what @grahamc said: https://github.com/grahamc/ofborg/issues/7#issuecomment-349151599

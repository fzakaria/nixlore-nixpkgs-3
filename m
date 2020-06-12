From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwc: init at 0.22-4
Date: Fri, 12 Jun 2020 10:35:28 +0000
Message-ID: <88975.rc439341081@nixpkgs.nixlore.dev>
In-Reply-To: <88975.rc439285249@nixpkgs.nixlore.dev>
References: <88975@nixpkgs.nixlore.dev> <88975.rc439285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88975#discussion_r439341081
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gwc/default.nix b/pkgs/applications/audio/gwc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libpulseaudio
> +    gtk2
> +    hicolor-icon-theme
> +    libsndfile
> +    fftw
> +    perl
> +    xdg_utils
> +    vorbis-tools

These where optional, for opening the online help (still works), and for batch processing (unneeded).

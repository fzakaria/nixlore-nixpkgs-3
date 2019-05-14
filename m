From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 19:56:15 +0000
Message-ID: <61366.rc283973527@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283501920@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283501920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283973527
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +  buildInputs = [
> +    avfs                   # recommended
> +    dde-dock                # build
> +    dde-polkit-agent
> +    dde-qt-dbus-factory    # build arch ?
> +    deepin-anything        # build run [amd64 i386]
> +    deepin-movie-reborn      # build arch

> I think they need this for `dde-video-preview-plugin` and properly `libdmr` in `deepin-movie-reborn`.
> 
> With that setup we should make `deepin-movie-reborn` a split package/multi output derivation I think.

I didn't understand well what you mean here.

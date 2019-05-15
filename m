From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Wed, 15 May 2019 01:39:51 +0000
Message-ID: <61366.rc284060166@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283501920@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283501920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r284060166
X-GitHub-Login: worldofpeace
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

`outputs = [ "out" "dev" ];` for `deepin-movie-reborn`.

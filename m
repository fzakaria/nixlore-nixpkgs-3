From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Wed, 18 Mar 2020 12:43:27 +0000
Message-ID: <78117.rc394317361@nixpkgs.nixlore.dev>
In-Reply-To: <78117.rc393056244@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.rc393056244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r394317361
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    xorg.libXfixes
> +    xorg.libXi
> +    xorg.libxkbfile
> +    xorg.xkeyboardconfig
> +
> +    libxkbcommon
> +    gnome3.zenity
> +    gnome-doc-utils

Move to `nativeBuildInputs` and open an issue upstream linking to https://wiki.gnome.org/Initiatives/GnomeGoals/NewDocumentationInfrastructure

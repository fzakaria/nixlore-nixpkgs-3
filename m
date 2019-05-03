From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 12:34:42 +0000
Message-ID: <59111.rc280756585@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280531042@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280531042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280756585
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  buildInputs = [ appimage-run gtk3 gsettings-desktop-schemas gobject-introspection ];
> +
> +  unpackPhase = ":";
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}
> +    cp $src $out/share/patchwork.AppImage

see error above

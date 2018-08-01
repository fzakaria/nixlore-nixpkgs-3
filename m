From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Wed, 01 Aug 2018 12:19:14 +0000
Message-ID: <44217.rc206856379@nixpkgs.nixlore.dev>
In-Reply-To: <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.patch.f2434d120855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206856379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +      currently recommend running gnome-builder inside a nix-shell with
> +      appropriate dependencies loaded.
> +    '';
> +    homepage = https://wiki.gnome.org/Apps/Builder;
> +    license = licenses.gpl3Plus;
> +    maintainers = gnome3.maintainers;
> +    platforms = platforms.linux;
> +  };

Could you remove the trailing space here?

From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Wed, 10 Oct 2018 10:23:05 +0000
Message-ID: <47631.rc224019560@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc223928519@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc223928519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224019560
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, boost
> +, meson
> +, pkgconfig
> +, wrapGAppsHook
> +, appstream-glib
> +, desktop-file-utils
> +, gtk3
> +, glib

seems to work, however i am not sure how anyone would know arcane wisdom this when packaging if not explicitly being told.

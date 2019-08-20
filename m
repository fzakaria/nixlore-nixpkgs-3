From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-characters: correct entry point
Date: Tue, 20 Aug 2019 20:08:44 +0000
Message-ID: <67110.rc315879867@nixpkgs.nixlore.dev>
In-Reply-To: <67110.rc315845653@nixpkgs.nixlore.dev>
References: <67110@nixpkgs.nixlore.dev> <67110.rc315845653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67110#discussion_r315879867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix b/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix
> @@ -1,38 +1,80 @@
> [...]
> +
>    buildInputs = [
> -    glib gtk3 gjs pango gsettings-desktop-schemas
> -    adwaita-icon-theme libunistring
> +    adwaita-icon-theme
> +    gjs
> +    glib
>      # typelib

Yeah, but with one dependency per line, we no longer need to add comments on the previous line.

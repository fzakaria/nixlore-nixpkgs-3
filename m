From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tour: init at 0.0.1
Date: Sun, 23 Feb 2020 11:52:52 +0000
Message-ID: <80323.rc382997202@nixpkgs.nixlore.dev>
In-Reply-To: <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
References: <80323@nixpkgs.nixlore.dev> <80323.patch.50ad33cd0208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80323#discussion_r382997202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -37,19 +37,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    pkgconfig
> +    appstream
>      desktop-file-utils
> +    gettext
>      meson
>      ninja
> -    wrapGAppsHook
> +    pkgconfig

```suggestion
    pkg-config
```

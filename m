From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Thu, 08 Feb 2018 06:57:37 +0000
Message-ID: <34726.rc166845455@nixpkgs.nixlore.dev>
In-Reply-To: <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev> <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#discussion_r166845455
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kde-gtk-config/default.nix b/pkgs/desktops/plasma-5/kde-gtk-config/default.nix
> @@ -2,19 +2,20 @@
> [...]
>  
>  mkDerivation {
>    name = "kde-gtk-config";
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [
>      ki18n kio glib gtk2 gtk3 karchive kcmutils kconfigwidgets kiconthemes
> -    knewstuff
> +    knewstuff gsettings_desktop_schemas gsettings_desktop_schemas

Why did you add it twice?

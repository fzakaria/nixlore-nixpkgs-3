From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matcha-gtk-theme: 2020-04-08 -> 2020-05-09
Date: Sat, 09 May 2020 10:41:46 +0000
Message-ID: <87368.rc422481399@nixpkgs.nixlore.dev>
In-Reply-To: <87368.patch.f4be67829572@nixpkgs.nixlore.dev>
References: <87368@nixpkgs.nixlore.dev> <87368.patch.f4be67829572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87368#discussion_r422481399
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/matcha/default.nix b/pkgs/data/themes/matcha/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "A stylish Design theme for GTK based desktop environments";
> -    homepage = "https://vinceliuice.github.io/theme-matcha";
> +    description = "A stylish flat Design theme for GTK based desktop environments";
> +    homepage = "https://github.com/vinceliuice/Matcha-gtk-theme";

The previous URL still contains a nice web page with lots of screenshots. I'd keep that one.

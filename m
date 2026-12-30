From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix dead homepages
Date: Wed, 30 Dec 2026 08:07:32 +0000
Message-ID: <608802.rc5095719145@nixpkgs.nixlore.dev>
In-Reply-To: <608802.patch.3e44a23c48b8@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev> <608802.patch.3e44a23c48b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802#discussion_r5095719145
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "C++ interface to the GLib library";
>  
> -    homepage = "https://gtkmm.org/";
> +    homepage = "https://gitlab.gnome.org/GNOME/glibmm";

this is still incorrect imo. that's not the homepage, but it's https://gtkmm.gnome.org as mentioned in the repo

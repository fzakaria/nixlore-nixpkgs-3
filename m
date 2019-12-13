From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mojave-gtk-theme: 2019-09-09 -> 2019-12-12
Date: Fri, 13 Dec 2019 18:35:18 +0000
Message-ID: <75601.rc357776890@nixpkgs.nixlore.dev>
In-Reply-To: <75601.rc357673532@nixpkgs.nixlore.dev>
References: <75601@nixpkgs.nixlore.dev> <75601.rc357673532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75601#discussion_r357776890
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/mojave/default.nix b/pkgs/data/themes/mojave/default.nix
> @@ -1,24 +1,32 @@
> [...]
> +    (fetchFromGitHub {
> +      owner = "vinceliuice";
> +      repo = pname;
> +      rev = version;
> +      sha256 = "0d5m9gh97db01ygqlp2sv9v1m183d9fgid9n9wms9r5rrrw6bs8m";
> +    })
> +    (fetchurl {
> +      url = "https://raw.githubusercontent.com/vinceliuice/Mojave-gtk-theme/images/macOS_Mojave_Wallpapers.tar.xz";

> This url will be stable https://github.com/vinceliuice/Mojave-gtk-theme/raw/11741a99d96953daf9c27e44c94ae50a7247c0ed/macOS_Mojave_Wallpapers.tar.xz

Changed to this URL.

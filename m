From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mojave-gtk-theme: 2019-09-09 -> 2019-12-12
Date: Fri, 13 Dec 2019 14:35:15 +0000
Message-ID: <75601.rc357673532@nixpkgs.nixlore.dev>
In-Reply-To: <75601.patch.455a66eaaec5@nixpkgs.nixlore.dev>
References: <75601@nixpkgs.nixlore.dev> <75601.patch.455a66eaaec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75601#discussion_r357673532
X-GitHub-Login: c0bw3b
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

Is that URL stable enough over time?

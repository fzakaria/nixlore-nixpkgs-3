From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mojave-gtk-theme: 2019-09-09 -> 2019-12-12
Date: Fri, 13 Dec 2019 15:12:53 +0000
Message-ID: <75601.rc357691017@nixpkgs.nixlore.dev>
In-Reply-To: <75601.rc357673532@nixpkgs.nixlore.dev>
References: <75601@nixpkgs.nixlore.dev> <75601.rc357673532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75601#discussion_r357691017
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

I think so. It has never changed in the git repository.

![Screenshot from 2019-12-13 12-11-52](https://user-images.githubusercontent.com/1217934/70810067-d6dd7800-1da1-11ea-982c-50fff9ed94e3.png)

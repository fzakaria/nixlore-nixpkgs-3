From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: fix fetchpatch hash
Date: Tue, 29 May 2018 06:35:35 +0000
Message-ID: <41193.rc191315926@nixpkgs.nixlore.dev>
In-Reply-To: <41193.patch.57578ff73238@nixpkgs.nixlore.dev>
References: <41193@nixpkgs.nixlore.dev> <41193.patch.57578ff73238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41193#discussion_r191315926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>      # Add missing test file bug753605-atsize.jpg
>      (fetchpatch {
>        url = https://git.gnome.org/browse/gdk-pixbuf/patch/?id=87f8f4bf01dfb9982c1ef991e4060a5e19fdb7a7;
> -      sha256 = "1slzywwnrzfx3zjzdsxrvp4g2q4skmv50pdfmyccp41j7bfyb2j0";
> +      sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";

This should not work – the URL redirects to a non-existing page. We will need to update all `git.gnome.org` links, since thy migrated to GitLab.

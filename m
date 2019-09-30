From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagescan: init at 3.59.2
Date: Mon, 30 Sep 2019 15:08:32 +0000
Message-ID: <69894.rc329631698@nixpkgs.nixlore.dev>
In-Reply-To: <69894.rc329325884@nixpkgs.nixlore.dev>
References: <69894@nixpkgs.nixlore.dev> <69894.rc329325884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69894#discussion_r329631698
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/imagescan/default.nix b/pkgs/misc/drivers/imagescan/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchgit, pkgconfig, patchelf, boost, udev, libusb, imagemagick
> +, sane-backends, gtkmm2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "imagescan-${version}";
> +  version = "3.59.2";
> +  src = fetchgit {

Thanks, I didn't knew that! I adjusted accordingly.

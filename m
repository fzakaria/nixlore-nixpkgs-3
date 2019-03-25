From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcos-dark-xfce-edition: init at f0ec359
Date: Mon, 25 Mar 2019 22:10:12 +0000
Message-ID: <57967.rc268873302@nixpkgs.nixlore.dev>
In-Reply-To: <57967.patch.ac9056d597ff@nixpkgs.nixlore.dev>
References: <57967@nixpkgs.nixlore.dev> <57967.patch.ac9056d597ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57967#discussion_r268873302
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/mcos-dark-xfce-edition/default.nix b/pkgs/data/themes/mcos-dark-xfce-edition/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, gtk-engine-murrine }:
> +
> +stdenv.mkDerivation rec {
> +  name = "mcos-dark-xfce-edition";

It is missing a version number. Maybe the date of the revision should be used for that.

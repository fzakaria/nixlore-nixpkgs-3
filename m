From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rounded-mgenplus: init at 20150602
Date: Sat, 12 May 2018 18:55:32 +0000
Message-ID: <39659.rc187780471@nixpkgs.nixlore.dev>
In-Reply-To: <39659.patch.50f5a417b229@nixpkgs.nixlore.dev>
References: <39659@nixpkgs.nixlore.dev> <39659.patch.50f5a417b229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39659#discussion_r187780471
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/rounded-mgenplus/default.nix b/pkgs/data/fonts/rounded-mgenplus/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchurl, p7zip }:
> +
> +let
> +  pname = "rounded-mgenplus";
> +  version = "2015-06-02";

You could also call the version `"20150602"` here and get rid of the `replaceStrings` below. Both date formats are acceptable and used by many packages. Your choice.

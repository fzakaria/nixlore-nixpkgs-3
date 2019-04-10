From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brook: init at 20190401
Date: Wed, 10 Apr 2019 13:30:28 +0000
Message-ID: <59201.rc273959185@nixpkgs.nixlore.dev>
In-Reply-To: <59201.rc273941968@nixpkgs.nixlore.dev>
References: <59201@nixpkgs.nixlore.dev> <59201.rc273941968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59201#discussion_r273959185
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/brook/default.nix b/pkgs/tools/networking/brook/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "brook";
> +  version = "v20190401";
> +  name = "${pname}-${version}";

Thanks for the review! `name` has been removed.

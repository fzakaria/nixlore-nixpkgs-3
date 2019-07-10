From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws: init at v0.3.2
Date: Wed, 10 Jul 2019 08:26:12 +0000
Message-ID: <64549.rc301942111@nixpkgs.nixlore.dev>
In-Reply-To: <64549.patch.27977f030f4f@nixpkgs.nixlore.dev>
References: <64549@nixpkgs.nixlore.dev> <64549.patch.27977f030f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64549#discussion_r301942111
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/claws/default.nix b/pkgs/tools/misc/claws/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "claws";
> +  version = "0.3.2";
> +
> +  goPackagePath = "github.com/thehowl/claws";

could use `"github.com/thehowl/${pname}"; though this is probably personal preference

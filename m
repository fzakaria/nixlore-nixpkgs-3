From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-auth: init at unstable-2017-07-24
Date: Wed, 26 Jul 2017 18:18:40 +0000
Message-ID: <27662.rc129654938@nixpkgs.nixlore.dev>
In-Reply-To: <27662.rc129652628@nixpkgs.nixlore.dev>
References: <27662@nixpkgs.nixlore.dev> <27662.rc129652628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27662#discussion_r129654938
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-auth/default.nix b/pkgs/tools/admin/aws-auth/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, jq, awscli }:
> +
> +stdenv.mkDerivation rec {
> +  version = "unstable-2017-07-24";

That is our current policy per https://nixos.org/nixpkgs/manual/#sec-package-naming

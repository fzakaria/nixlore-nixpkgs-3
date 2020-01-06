From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/gpup
Date: Mon, 06 Jan 2020 10:59:29 +0000
Message-ID: <76917.rc363247921@nixpkgs.nixlore.dev>
In-Reply-To: <76917.patch.53d27aad82bc@nixpkgs.nixlore.dev>
References: <76917@nixpkgs.nixlore.dev> <76917.patch.53d27aad82bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76917#discussion_r363247921
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gpup/default.nix b/pkgs/development/tools/gpup/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "gpup";
> +  version = "1.6.1";
> +  rev = "95727c319393a0c7d2add7cc0f454f158989a966";

Move to `src.rev`

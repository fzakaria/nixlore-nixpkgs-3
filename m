From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Thu, 07 Nov 2019 08:42:07 +0000
Message-ID: <72889.rc343529858@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343178805@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343529858
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, pkgs, fetchFromGitHub, rustPlatform, CoreServices, Security
> +, cf-private }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lorri";
> +  version = "rolling-release-2019-10-30";

Cool - I'm happy to change this to reflect a new release of `lorri`. For now, I think that `rolling-release-2019-10-30` is an accurate name for the revision this is pulling from.

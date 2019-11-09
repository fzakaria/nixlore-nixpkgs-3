From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Sat, 09 Nov 2019 02:55:31 +0000
Message-ID: <72889.rc344425826@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343178805@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r344425826
X-GitHub-Login: 0x4A6F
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

Thanks for the porting effort.
I think `unstable-YYYY-MM-DD` is the preferred naming schema. But 0.5 is released soon. So no further change needed.

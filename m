From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.75.1 -> 2.80.0
Date: Mon, 05 Feb 2018 07:44:22 +0000
Message-ID: <34612.rc165898564@nixpkgs.nixlore.dev>
In-Reply-To: <34612@nixpkgs.nixlore.dev>
References: <34612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34612#discussion_r165898564
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/carthage/default.nix b/pkgs/development/mobile/carthage/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchzip, makeWrapper,
> +  /*need xcode version 9 or above*/
> +  /*xcodeVersion ? "9",
> +  xcodeBaseDir ? "/Applications/Xcode.app"*/
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "carthage-${version}";

The `fastlane` stuff looks fine but this file was not meant for this PR?

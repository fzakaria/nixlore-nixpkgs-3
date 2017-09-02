From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Sat, 02 Sep 2017 06:04:09 +0000
Message-ID: <28726.rc136690138@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136013895@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136013895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136690138
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, cmake, libyamlcpp, libevdev,
> +  libudev }:
> +
> +let
> +  libyamlcppWithoutBoost = libyamlcpp.overrideAttrs (oldAttrs: rec {

Ok, done. :+1:

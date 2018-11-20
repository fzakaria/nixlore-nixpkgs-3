From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Tue, 20 Nov 2018 19:04:04 +0000
Message-ID: <50313.rc235131109@nixpkgs.nixlore.dev>
In-Reply-To: <50313.rc233358450@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev> <50313.rc233358450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#discussion_r235131109
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/autospotting/default.nix b/pkgs/applications/misc/autospotting/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "AutoSpotting-${version}";
> +  version = "unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587";

Fixed. Much cleaner too glad to know that now.

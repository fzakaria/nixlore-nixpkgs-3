From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wuzz: init at 2017-02-05
Date: Sun, 05 Feb 2017 22:29:56 +0000
Message-ID: <22464.rc99502109@nixpkgs.nixlore.dev>
In-Reply-To: <22464.patch.82a6ea9c6d9b@nixpkgs.nixlore.dev>
References: <22464@nixpkgs.nixlore.dev> <22464.patch.82a6ea9c6d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22464#discussion_r99502109
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wuzz/default.nix b/pkgs/tools/networking/wuzz/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, pkgconfig, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "wuzz";
> +  version = "89bebba7a4a00c52e97d411a3e82660189adc4ff";

Git revisions are invalid versions; please use the commit date in ISO 8601 format.

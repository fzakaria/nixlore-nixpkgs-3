From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Tue, 29 Nov 2016 06:43:14 +0000
Message-ID: <20607.rc89949146@nixpkgs.nixlore.dev>
In-Reply-To: <20607.patch.1be1a0001f41@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev> <20607.patch.1be1a0001f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#discussion_r89949146
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.6";
> +  name = "wordgrinder-${version}";
> +
> +  src = fetchurl {

`fetchFromGitHub` can be also used.

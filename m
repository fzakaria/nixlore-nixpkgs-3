From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exifprobe: init at 2.1.0
Date: Sun, 16 Feb 2020 00:50:59 +0000
Message-ID: <80205.rc379866520@nixpkgs.nixlore.dev>
In-Reply-To: <80205.patch.2ccbfa4b22ad@nixpkgs.nixlore.dev>
References: <80205@nixpkgs.nixlore.dev> <80205.patch.2ccbfa4b22ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80205#discussion_r379866520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/exifprobe/default.nix b/pkgs/tools/graphics/exifprobe/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "exifprobe";
> +  version = "2.1.0";

how was this version determined?

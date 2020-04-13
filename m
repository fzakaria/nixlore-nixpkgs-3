From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.5.0
Date: Mon, 13 Apr 2020 13:00:37 +0000
Message-ID: <67615.rc407466426@nixpkgs.nixlore.dev>
In-Reply-To: <67615.patch.b3d8ba1f01d6@nixpkgs.nixlore.dev>
References: <67615@nixpkgs.nixlore.dev> <67615.patch.b3d8ba1f01d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67615#discussion_r407466426
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "gomplate";
> +  version = "3.5.0";

3.6.0 is available https://github.com/hairyhenderson/gomplate/releases

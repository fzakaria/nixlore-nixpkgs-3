From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Wed, 15 Apr 2020 12:57:37 +0000
Message-ID: <83537.rc408820479@nixpkgs.nixlore.dev>
In-Reply-To: <83537.patch.8930a67d1919@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev> <83537.patch.8930a67d1919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#discussion_r408820479
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/line-awesome/default.nix b/pkgs/data/fonts/line-awesome/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +let
> +  version = "1.3.0";

You can use the normal `version` and `pname` split within `stdenv.mkDerivation` now.

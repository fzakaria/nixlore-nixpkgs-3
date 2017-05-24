From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pgcli to 1.5.1
Date: Wed, 24 May 2017 19:21:52 +0000
Message-ID: <26044.rc118342467@nixpkgs.nixlore.dev>
In-Reply-To: <26044.rc118219314@nixpkgs.nixlore.dev>
References: <26044@nixpkgs.nixlore.dev> <26044.rc118219314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26044#discussion_r118342467
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgcli/default.nix b/pkgs/development/tools/database/pgcli/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, pythonPackages, fetchFromGitHub }:
> +
> +pythonPackages.buildPythonPackage rec {

Thanks, fixed.

From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fffuu: init at unstable-2018-05-26
Date: Thu, 10 Jan 2019 05:22:20 +0000
Message-ID: <52588.rc246639021@nixpkgs.nixlore.dev>
In-Reply-To: <52588.patch.a460545927f5@nixpkgs.nixlore.dev>
References: <52588@nixpkgs.nixlore.dev> <52588.patch.a460545927f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52588#discussion_r246639021
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fffuu/default.nix b/pkgs/tools/misc/fffuu/default.nix
> @@ -0,0 +1,47 @@
> +{ mkDerivation, haskellPackages, fetchFromGitHub, lib }:
> +
> +mkDerivation rec {
> +  pname = "fffuu";
> +  version = "unstable-2018-05-26";

I think you only need the date `2018-05-26` is sufficient.

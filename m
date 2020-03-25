From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixiecore: init at 2020-03-25
Date: Wed, 25 Mar 2020 20:02:08 +0000
Message-ID: <83373.rc398133223@nixpkgs.nixlore.dev>
In-Reply-To: <83373.patch.78fbe7dba6c8@nixpkgs.nixlore.dev>
References: <83373@nixpkgs.nixlore.dev> <83373.patch.78fbe7dba6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83373#discussion_r398133223
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiecore/default.nix b/pkgs/tools/networking/pixiecore/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "netboot";

shouldn't this be `pixiecore` (per the [relevant manual entry](https://nixos.org/nixpkgs/manual/#sec-package-naming))? you can still point to a different repo below

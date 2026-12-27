From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.skytemple-files: fix build
Date: Sun, 27 Dec 2026 00:17:17 +0000
Message-ID: <607796.rc5063629708@nixpkgs.nixlore.dev>
In-Reply-To: <607796.rc5063424193@nixpkgs.nixlore.dev>
References: <607796@nixpkgs.nixlore.dev> <607796.rc5063424193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607796#discussion_r5063629708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
> @@ -46,6 +47,19 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-s7r6wS7H19+is3CFr+dLaTiq0N/gaO/8IFknmr+OAJk=";
>    };
>  
> +  patches = [
> +    # Fix compatibility with Pillow 13, pending upstream inclusion:
> +    # https://github.com/SkyTemple/skytemple-files/pull/593

Indeed. Done

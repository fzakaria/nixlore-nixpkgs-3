From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: init at v0.23.0
Date: Sat, 31 Aug 2019 22:35:04 +0000
Message-ID: <66710.rc319738107@nixpkgs.nixlore.dev>
In-Reply-To: <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
References: <66710@nixpkgs.nixlore.dev> <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66710#discussion_r319738107
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tusk/default.nix b/pkgs/applications/office/tusk/default.nix
> @@ -0,0 +1,33 @@
> +{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3 }:
> +
> +let
> +  pname = "tusk";
> +  version = "0.23.0";
> +in appimageTools.wrapType2 rec {
> +  name = "${pname}-v${version}";

Please omit the `v`.

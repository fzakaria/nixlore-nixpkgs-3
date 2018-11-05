From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 18:04:20 +0000
Message-ID: <49769.rc230852539@nixpkgs.nixlore.dev>
In-Reply-To: <49769.rc230844887@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.rc230844887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230852539
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>    let
>      mupdf_modded = mupdf.overrideAttrs (attrs: {
>        name = "mupdf-1.10a";

Doesn't work, because the `name` attribute is already determined at this point

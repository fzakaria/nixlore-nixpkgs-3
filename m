From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 17:41:05 +0000
Message-ID: <49769.rc230844887@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.9ec40cc3bfd5@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.9ec40cc3bfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230844887
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>    let
>      mupdf_modded = mupdf.overrideAttrs (attrs: {
>        name = "mupdf-1.10a";

```suggestion
      pname = "mupdf";
```

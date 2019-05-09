From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.14.0 -> 1.15.0
Date: Thu, 09 May 2019 21:41:31 +0000
Message-ID: <61196.rc282676946@nixpkgs.nixlore.dev>
In-Reply-To: <61196.patch.e6a7b7f0d572@nixpkgs.nixlore.dev>
References: <61196@nixpkgs.nixlore.dev> <61196.patch.e6a7b7f0d572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61196#discussion_r282676946
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -14,24 +14,17 @@ let
> [...]
>  
>  in stdenv.mkDerivation rec {
> -  version = "1.14.0";
> +  version = "1.15.0";
>    name = "mupdf-${version}";
>  
>    src = fetchurl {
>      url = "https://mupdf.com/downloads/archive/${name}-source.tar.gz";

Upstream also provides a lighter .tar.xz
(saves some bandwidth)

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.12.2 -> 1.12.3
Date: Mon, 11 Dec 2017 09:23:03 +0000
Message-ID: <32477.rc156017790@nixpkgs.nixlore.dev>
In-Reply-To: <32477.rc156008330@nixpkgs.nixlore.dev>
References: <32477@nixpkgs.nixlore.dev> <32477.rc156008330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32477#discussion_r156017790
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/validate/default.nix b/pkgs/development/libraries/gstreamer/validate/default.nix
> @@ -3,7 +3,7 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "gst-validate-1.12.2";
> +  name = "gst-validate-1.12.3";

Fixed in 9ebcc8db01cd1797a8bfcdd5b04643e6e92b6bb2

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.12.2 -> 1.12.3
Date: Mon, 11 Dec 2017 09:02:40 +0000
Message-ID: <32477.rc156013304@nixpkgs.nixlore.dev>
In-Reply-To: <32477.rc156008330@nixpkgs.nixlore.dev>
References: <32477@nixpkgs.nixlore.dev> <32477.rc156008330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32477#discussion_r156013304
X-GitHub-Login: vcunat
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

Note: due to openssl security update, this now got to master, so any fixes should go there directly.

From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Gstreamer: 1.14.0 -> 1.14.2
Date: Thu, 30 Aug 2018 20:02:18 +0000
Message-ID: <45776.rc214162726@nixpkgs.nixlore.dev>
In-Reply-To: <45776.rc214024812@nixpkgs.nixlore.dev>
References: <45776@nixpkgs.nixlore.dev> <45776.rc214024812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45776#discussion_r214162726
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
> @@ -5,7 +5,7 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gst-vaapi-${version}";
> -  version = "1.14.0";
> +  version = "1.14.2";

But now it works?

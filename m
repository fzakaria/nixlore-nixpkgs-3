From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:29:27 +0000
Message-ID: <70690.rc346058092@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.b32481a6873b@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.b32481a6873b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346058092
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
> @@ -1,39 +1,63 @@
> [...]
> +    flex
> +    perl
> +  ];
>  
> -  propagatedBuildInputs = [ gst-plugins-base libxml2 ];
> +  propagatedBuildInputs = [
> +    gst-plugins-base
> +    libxml2

I don't see `libxml2` in `gst-editing-services-1.0.pc`.

From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 15:06:15 +0000
Message-ID: <88950.rc431213846@nixpkgs.nixlore.dev>
In-Reply-To: <88950.rc431003160@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.rc431003160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r431213846
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -85,63 +90,71 @@ in stdenv.mkDerivation rec {
> [...]
> +    libwebsockets
>      libxml2
> +    libxslt
>      lilv
>      lrdf
>      lv2
>      pango
> +    perl

It's used in a few tools and in the build iiuc:  https://github.com/Ardour/ardour/search?q=perl&unscoped_q=perl

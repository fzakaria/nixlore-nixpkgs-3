From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jack tools
Date: Thu, 22 Nov 2018 00:37:05 +0000
Message-ID: <48684.rc235574195@nixpkgs.nixlore.dev>
In-Reply-To: <48684.rc226465997@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev> <48684.rc226465997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684#discussion_r235574195
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +,freeglut, libsndfile, libsamplerate, liblo, ncurses, libtool, xorg, asciidoc, libxslt, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "jack-tools-${version}";
> +  version = "20131226";
> +
> +  src = fetchgit {
> +    url    = https://salsa.debian.org/multimedia-team/jack-tools.git;

done

From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Thu, 22 Nov 2018 00:47:30 +0000
Message-ID: <50898.rc235575297@nixpkgs.nixlore.dev>
In-Reply-To: <50898.rc235568512@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.rc235568512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235575297
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, alsaLib
> +, pkgconfig
> +, glib
> +, boost
> +, python36Packages
> +}:
> +
> +buildPythonPackage rec {

If it is done as a python application, can you still import it as a library?, cause that is how it is mostly used.

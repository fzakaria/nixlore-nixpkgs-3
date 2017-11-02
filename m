From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kisslicer: init at 1.6.2
Date: Thu, 02 Nov 2017 03:51:48 +0000
Message-ID: <30595.rc148438290@nixpkgs.nixlore.dev>
In-Reply-To: <30595.rc148393113@nixpkgs.nixlore.dev>
References: <30595@nixpkgs.nixlore.dev> <30595.rc148393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30595#discussion_r148438290
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kisslicer/default.nix b/pkgs/tools/misc/kisslicer/default.nix
> @@ -0,0 +1,55 @@
> +{ fetchurl
> +, libX11
> +, mesa
> +, makeWrapper
> +, stdenv
> +, unzip
> +, inidir ? "\\\$HOME/.config/kisslicer"

Done.

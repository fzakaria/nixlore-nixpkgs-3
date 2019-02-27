From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Wed, 27 Feb 2019 07:44:35 +0000
Message-ID: <56428.rc260624131@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260581945@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260581945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r260624131
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ping/default.nix b/pkgs/development/web/ping/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, gtksourceview
> +, json-glib
> +, libsoup
> +, libgee
> +, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ping-${version}";

Oh, I didn't know the difference between ```name``` and ```pname```, thanks !

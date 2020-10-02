From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvls: init at 0.20
Date: Fri, 02 Oct 2020 17:31:17 +0000
Message-ID: <83386.rc498955782@nixpkgs.nixlore.dev>
In-Reply-To: <83386.rc498752210@nixpkgs.nixlore.dev>
References: <83386@nixpkgs.nixlore.dev> <83386.rc498752210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83386#discussion_r498955782
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, libgee
> +, gobject-introspection
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gvls";
> +  version = "0.14.3";

Yep, was planned.

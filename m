From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 20:34:38 +0000
Message-ID: <36122.rc171955960@nixpkgs.nixlore.dev>
In-Reply-To: <36122.r100903515@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.r100903515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171955960
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, gobjectIntrospection, networkmanager_openvpn, wrapGAppsHook
> +, gdk_pixbuf }:
> +
> +  with pythonPackages;
> +
> +  buildPythonApplication rec {
> +  pname = "eduvpn-client";
> +  version = "1.0rc11";

Why not use a stable version from PyPI? https://pypi.org/project/eduvpn-client/

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Wed, 05 Dec 2018 16:59:35 +0000
Message-ID: <36122.rc239152246@nixpkgs.nixlore.dev>
In-Reply-To: <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r239152246
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/python-eduvpn-client/default.nix b/pkgs/tools/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,47 @@
> +{ pkgs, stdenv, fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3

`pkgs` is not used, so no need to have it here.

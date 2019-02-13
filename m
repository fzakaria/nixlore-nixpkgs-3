From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 19:11:11 +0000
Message-ID: <55658.rc256545136@nixpkgs.nixlore.dev>
In-Reply-To: <55658.rc256093968@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.rc256093968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256545136
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx_effects/default.nix b/pkgs/development/python-modules/aiolifx_effects/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv,
> +  fetchPypi,
> +  buildPythonPackage,
> +  aiolifx
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiolifx_effects";

I originally did that, but I would get a 404 error when using a `-`. Did you have success with this syntax ?

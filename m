From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Sun, 23 Feb 2020 22:34:30 +0000
Message-ID: <77884.rc383045237@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc383030135@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc383030135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r383045237
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, requests
> +, tqdm, websocket_client, pytest, pillow, mock, isPy27 }:
> +
> +buildPythonPackage rec {
> +  pname = "mpv-jsonipc";
> +  version = "unstable-2020-02-01";

I'm confused. What does `python-plexapi` have to do with `mpv-jsonipc`? They're two different libraries with different purposes?

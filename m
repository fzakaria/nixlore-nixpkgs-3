From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Thu, 27 Feb 2020 00:55:47 +0000
Message-ID: <77884.rc384856787@nixpkgs.nixlore.dev>
In-Reply-To: <77884.rc384828416@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.rc384828416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384856787
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv-jsonipc/default.nix b/pkgs/development/python-modules/mpv-jsonipc/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, requests
> +, tqdm, websocket_client, pythonOlder }:
> +
> +buildPythonPackage rec {
> +  pname = "mpv-jsonipc";

I didn't realize it was being published on pypi. They're not tagging releases on GitHub though. I'm going to file an issue so we can ship a tagged release instead.

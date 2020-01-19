From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 08:13:16 +0000
Message-ID: <78011.rc368274385@nixpkgs.nixlore.dev>
In-Reply-To: <78011.patch.d4817077b7b1@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.patch.d4817077b7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368274385
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, requests, tqdm, websocket_client }:
> +
> +buildPythonPackage rec {
> +  pname = "PlexAPI";
> +  version = "3.2.0";

3.3.0 is not tagged on GitHub, so I just stuck with 3.2.0 for now.

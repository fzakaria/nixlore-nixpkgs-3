From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 20:56:37 +0000
Message-ID: <78011.rc368322105@nixpkgs.nixlore.dev>
In-Reply-To: <78011.rc368274385@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.rc368274385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368322105
X-GitHub-Login: jonringer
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

you can raise an issue upstream, most release managers generally like to keep on top of stuff like that

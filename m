From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Wed, 26 Feb 2020 23:24:42 +0000
Message-ID: <77884.rc384828416@nixpkgs.nixlore.dev>
In-Reply-To: <77884@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384828416
X-GitHub-Login: jonringer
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

this should match the pypi name https://pypi.org/project/python-mpv-jsonipc/
```suggestion
  pname = "python-mpv-jsonipc";
```

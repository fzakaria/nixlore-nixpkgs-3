From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask: 1.0.3 -> 1.1.0
Date: Sat, 24 Aug 2019 13:11:17 +0000
Message-ID: <64332.rc317357300@nixpkgs.nixlore.dev>
In-Reply-To: <64332.patch.88fca4fd2f89@nixpkgs.nixlore.dev>
References: <64332@nixpkgs.nixlore.dev> <64332.patch.88fca4fd2f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64332#discussion_r317357300
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
> @@ -2,12 +2,12 @@
>  , itsdangerous, click, werkzeug, jinja2, pytest }:
>  
>  buildPythonPackage rec {
> -  version = "1.0.3";
> +  version = "1.1.0";

Version 1.1.1 was released 3 days after your sent this PR. Might be a chance to upgrade this before it gets merged.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: 2.3.10 -> 3.0.1
Date: Fri, 16 Feb 2018 13:11:25 +0000
Message-ID: <34891.rc168752040@nixpkgs.nixlore.dev>
In-Reply-To: <34891.patch.b431193ad15a@nixpkgs.nixlore.dev>
References: <34891@nixpkgs.nixlore.dev> <34891.patch.b431193ad15a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34891#discussion_r168752040
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -1,38 +1,39 @@
>  { lib
>  , buildPythonPackage
>  , fetchPypi
> +, fetchpatch

Can you drop this?

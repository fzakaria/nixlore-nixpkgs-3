From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 17:08:09 +0000
Message-ID: <84793.rc406350334@nixpkgs.nixlore.dev>
In-Reply-To: <84793.patch.a27547e6af9d@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.patch.a27547e6af9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406350334
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -41,6 +41,8 @@ buildPythonPackage rec {
>      objgraph pytest pytestcov pathpy requests_toolbelt pytest-services
>    ];
>  
> +  doCheck = false;

why?

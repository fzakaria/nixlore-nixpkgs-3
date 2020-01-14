From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.20.8 -> 1.22.4, modemmanager: 1.10.6 -> 1.12.2
Date: Tue, 14 Jan 2020 19:02:36 +0000
Message-ID: <76205.rc366517491@nixpkgs.nixlore.dev>
In-Reply-To: <76205.rc366154401@nixpkgs.nixlore.dev>
References: <76205@nixpkgs.nixlore.dev> <76205.rc366154401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76205#discussion_r366517491
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -1,15 +1,17 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-dbusmock";
> -  version = "0.18.3";
> +  version = "0.19";
>  
> -  src = fetchPypi {

https://github.com/martinpitt/python-dbusmock/issues/58

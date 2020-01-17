From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set major updates
Date: Fri, 17 Jan 2020 19:44:37 +0000
Message-ID: <76059.rc368106164@nixpkgs.nixlore.dev>
In-Reply-To: <76059.rc367922851@nixpkgs.nixlore.dev>
References: <76059@nixpkgs.nixlore.dev> <76059.rc367922851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76059#discussion_r368106164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
> @@ -8,11 +8,12 @@
>  
>  buildPythonPackage rec {
>    pname = "gunicorn";
> -  version = "19.9.0";
> +  version = "20.0.4";

opening a ticket is more action-able :), I unfortunately don't have time to look into this :(

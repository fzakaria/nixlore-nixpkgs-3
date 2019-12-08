From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fplll: 5.2.1 -> 5.3.0, python.pkgs.fpylll: 0.4.1dev -> 0.5.0dev
Date: Sun, 08 Dec 2019 18:02:59 +0000
Message-ID: <74372.rc355203755@nixpkgs.nixlore.dev>
In-Reply-To: <74372.patch.0dcd09b1b608@nixpkgs.nixlore.dev>
References: <74372@nixpkgs.nixlore.dev> <74372.patch.0dcd09b1b608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74372#discussion_r355203755
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -14,13 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "fpylll";
> -  version = "0.4.1dev";
> +  version = "0.5.0dev";
>  
> +  # src = lib.cleanSource /home/timo/repos/fpylll;

Do you want to keep it for the next time you need to patch something?

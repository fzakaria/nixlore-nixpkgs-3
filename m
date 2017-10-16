From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Mon, 16 Oct 2017 02:38:11 +0000
Message-ID: <30442.rc144745186@nixpkgs.nixlore.dev>
In-Reply-To: <30442.rc144724830@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.rc144724830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144745186
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15567,6 +15578,27 @@ in {
>      };
>    };
>  
> +  pipenv = buildPythonPackage rec {
> +    name = "pipenv-8.2.7";
> +
> +    src = pkgs.fetchurl {

ok, changed

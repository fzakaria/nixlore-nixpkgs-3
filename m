From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sasview: unstable -> 4.2.0
Date: Tue, 16 Oct 2018 15:15:10 +0000
Message-ID: <48565.rc225585618@nixpkgs.nixlore.dev>
In-Reply-To: <48565.patch.b8e6e15e0605@nixpkgs.nixlore.dev>
References: <48565@nixpkgs.nixlore.dev> <48565.patch.b8e6e15e0605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48565#discussion_r225585618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
> @@ -3,14 +3,14 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "sasmodels-unstable";
> -  version = "2018-04-27";
> +  pname = "sasmodels";
> +  version = "v0.98";

same as above.

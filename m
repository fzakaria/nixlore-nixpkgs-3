From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytun: init at 2.2.1
Date: Sun, 11 Dec 2016 15:56:20 +0000
Message-ID: <21074.rc91858522@nixpkgs.nixlore.dev>
In-Reply-To: <21074.rc91858297@nixpkgs.nixlore.dev>
References: <21074@nixpkgs.nixlore.dev> <21074.rc91858297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21074#discussion_r91858522
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9114,6 +9114,27 @@ in {
>  
>    };
>  
> +  pytun = buildPythonPackage rec {
> +    name = "pytun-${version}";
> +    version = "2.2.1";
> +    rev = "v${version}";
> +

Done!

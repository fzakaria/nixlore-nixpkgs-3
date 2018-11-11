From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 05:18:07 +0000
Message-ID: <49676.rc232474731@nixpkgs.nixlore.dev>
In-Reply-To: <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.patch.54609c7f20e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r232474731
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>  
>    };
>  
> -  propogatedBuildInputs = [ six enum34 ];
> +  propagatedBuildInputs = [ six enum34 ];

xD oops

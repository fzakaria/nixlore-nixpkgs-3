From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.7 -> 1.9
Date: Mon, 14 Jan 2019 13:37:02 +0000
Message-ID: <53937.rc247493302@nixpkgs.nixlore.dev>
In-Reply-To: <53937.patch.034e4a0f5666@nixpkgs.nixlore.dev>
References: <53937@nixpkgs.nixlore.dev> <53937.patch.034e4a0f5666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53937#discussion_r247493302
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -5,18 +5,18 @@ let
> [...]
>      inherit pname version;
> -    sha256 = "c4eba4203bddaa7bc9d54971d2afeeebab0bc80ce89be1375a41a07c4e82b62f";
> +    sha256 = "115r99l6xfliafgkpcf0mndqrvijix5mflg2i56s7xwqr3ch8z9k";
>    };
>  
>    doCheck = false;
>  
>    propagatedBuildInputs = with python3.pkgs;

I'm not seeing all of these declared https://github.com/beancount/fava/blob/088d6ba091d718fc42b21051fa35894fbfb22d23/setup.py#L33

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 26 Sep 2019 00:44:43 +0000
Message-ID: <53416.rc328395333@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r293432647@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r293432647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r328395333
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/persisting-theory/default.nix b/pkgs/development/python-modules/persisting-theory/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  checkInputs = [ nose ];
> +
> +  checkPhase = "nosetests";
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://code.eliotberriot.com/eliotberriot/persisting-theory;

https

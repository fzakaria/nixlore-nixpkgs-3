From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: init at 0.4
Date: Wed, 22 Jan 2020 12:10:26 +0000
Message-ID: <78226.rc369524107@nixpkgs.nixlore.dev>
In-Reply-To: <78226.rc369411234@nixpkgs.nixlore.dev>
References: <78226@nixpkgs.nixlore.dev> <78226.rc369411234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78226#discussion_r369524107
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4545,6 +4545,8 @@ in {
>  
>    pamqp = callPackage ../development/python-modules/pamqp { };
>  
> +  pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
> +

whoops, of course. thanks :)

(I wonder if this knowledge could be encoded in CI tests)

From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grammalecte: init at v0.5.17
Date: Sat, 10 Jun 2017 21:35:52 +0000
Message-ID: <26505.rc121266913@nixpkgs.nixlore.dev>
In-Reply-To: <26505.rc121266894@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev> <26505.rc121266894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505#discussion_r121266913
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7126,6 +7126,30 @@ in {
>      };
>    };
>  
> +  grammalecte = buildPythonPackage rec {

It's also used as a module. ex: https://gitlab.com/geeklhem/flycheck-grammalecte 
I can create python-packages and app for cli ? 

can i put cli in application/office or in development/libraries like aspell or gtkspell ?

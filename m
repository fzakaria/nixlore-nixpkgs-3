From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.bump2version: init at 1.0.0
Date: Fri, 14 Feb 2020 02:58:13 +0000
Message-ID: <80053.rc379229466@nixpkgs.nixlore.dev>
In-Reply-To: <80053.r358686779@nixpkgs.nixlore.dev>
References: <80053@nixpkgs.nixlore.dev> <80053.r358686779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80053#discussion_r379229466
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Version-bump your software with a single command";
> +    longDescription = ''
> +      A small command line tool to simplify releasing software by updating all version strings in your source code by the correct increment. Also creates commits and tags:

you need to wrap the lines manually unfortunately, ~80 characters

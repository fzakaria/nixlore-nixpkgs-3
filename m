From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Tue, 23 Jul 2019 09:47:45 +0000
Message-ID: <65294.rc306227390@nixpkgs.nixlore.dev>
In-Reply-To: <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306227390
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,54 +1,50 @@
> [...]
> +  checkInputs = with python2Packages; [
> +    parameterized
> +    pytest
> +  ];
>  
>    # the original repository is abandoned, development is now happening here:
>    src = fetchFromGitHub {
>      owner = "linkcheck";

org has changed to ```linkchecker```.

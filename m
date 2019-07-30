From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Tue, 30 Jul 2019 20:39:54 +0000
Message-ID: <63673.rc308931891@nixpkgs.nixlore.dev>
In-Reply-To: <63673.rc304580526@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev> <63673.rc304580526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#discussion_r308931891
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -724,6 +724,8 @@ in
>  
>    chkcrontab = callPackage ../tools/admin/chkcrontab { };
>  
> +  codespell = with python3Packages; toPythonApplication codespell;

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L89-L90

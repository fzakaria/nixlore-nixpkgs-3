From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Wed, 17 Jul 2019 18:29:48 +0000
Message-ID: <63673.rc304580526@nixpkgs.nixlore.dev>
In-Reply-To: <63673.patch.2b8db09be6d7@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev> <63673.patch.2b8db09be6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#discussion_r304580526
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -724,6 +724,8 @@ in
>  
>    chkcrontab = callPackage ../tools/admin/chkcrontab { };
>  
> +  codespell = with python3Packages; toPythonApplication codespell;

What does `toPythonApplication` do?

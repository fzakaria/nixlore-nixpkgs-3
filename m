From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Second attempt] php74: init at 7.4.0
Date: Mon, 25 Nov 2019 15:55:11 +0000
Message-ID: <73883.rc350268488@nixpkgs.nixlore.dev>
In-Reply-To: <73883.rc350037068@nixpkgs.nixlore.dev>
References: <73883@nixpkgs.nixlore.dev> <73883.rc350037068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73883#discussion_r350268488
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -254,14 +255,14 @@ let
> [...]
> +  pcs = assert !isPhp74; buildPecl {
>      version = "1.3.3";
>      pname = "pcs";
>  
>      sha256 = "0d4p1gpl8gkzdiv860qzxfz250ryf0wmjgyc8qcaaqgkdyh5jy5p";
>    };
>  
> -  pdo_sqlsrv = buildPecl {

Fixed :)

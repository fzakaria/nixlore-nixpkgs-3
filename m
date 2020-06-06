From: "jhthorsen" <jhthorsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Sat, 06 Jun 2020 10:37:11 +0000
Message-ID: <88940.rc436258019@nixpkgs.nixlore.dev>
In-Reply-To: <88940.patch.497ac5b423d0@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.patch.497ac5b423d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r436258019
X-GitHub-Login: jhthorsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12420,6 +12468,22 @@ let
>      };
>    };
>  
> +  MojoIRC = buildPerlPackage {
> +    pname = "Mojo-IRC";

Mojo::IRC is no longer required by Convos.

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Sat, 06 Jun 2020 19:17:11 +0000
Message-ID: <88940.rc436293520@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc436258019@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc436258019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r436293520
X-GitHub-Login: stigtsp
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

Thx for spotting this. I've removed Mojo::IRC from this PR.

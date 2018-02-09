From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Fri, 09 Feb 2018 02:03:25 +0000
Message-ID: <34647.rc167123351@nixpkgs.nixlore.dev>
In-Reply-To: <34647.rc167118866@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.rc167118866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r167123351
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -0,0 +1,85 @@
> +{ lib
> +, stdenv

Indeed, `stdenv` isn't.

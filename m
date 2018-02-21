From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Wed, 21 Feb 2018 23:16:27 +0000
Message-ID: <34296.rc169809276@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc165808483@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc165808483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r169809276
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5295,6 +5295,25 @@ in {
>      };
>    };
>  
> +  isso = buildPythonPackage rec {

is it ok if I do it like this?
https://github.com/NixOS/nixpkgs/pull/13587/files#diff-036410e9211b4336186fc613f7200b12R9553

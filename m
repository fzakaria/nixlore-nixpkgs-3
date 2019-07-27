From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snscrape: 0.2.0 -> 0.3.0
Date: Sat, 27 Jul 2019 03:12:46 +0000
Message-ID: <64054.rc307950929@nixpkgs.nixlore.dev>
In-Reply-To: <64054.rc304283859@nixpkgs.nixlore.dev>
References: <64054@nixpkgs.nixlore.dev> <64054.rc304283859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64054#discussion_r307950929
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
> @@ -24,6 +25,7 @@ buildPythonPackage rec {
>      snscrape --help
>    '';
>  
> +  buildInputs = [ setuptools_scm ];

Thanks, fixed.

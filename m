From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snscrape: 0.2.0 -> 0.3.0
Date: Wed, 17 Jul 2019 08:40:41 +0000
Message-ID: <64054.rc304283859@nixpkgs.nixlore.dev>
In-Reply-To: <64054.patch.242e3b3c3f44@nixpkgs.nixlore.dev>
References: <64054@nixpkgs.nixlore.dev> <64054.patch.242e3b3c3f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64054#discussion_r304283859
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
> @@ -24,6 +25,7 @@ buildPythonPackage rec {
>      snscrape --help
>    '';
>  
> +  buildInputs = [ setuptools_scm ];

nativeBuildInputs

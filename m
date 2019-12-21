From: "david-sawatzke" <david-sawatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csfml: 2.4 -> 2.5
Date: Sat, 21 Dec 2019 16:45:59 +0000
Message-ID: <76114.rc360657744@nixpkgs.nixlore.dev>
In-Reply-To: <76114.rc360626402@nixpkgs.nixlore.dev>
References: <76114@nixpkgs.nixlore.dev> <76114.rc360626402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76114#discussion_r360657744
X-GitHub-Login: david-sawatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
> @@ -10,8 +10,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "SFML";
>      repo  = "CSFML";
> -    rev   = "b5facb85d13bff451a5fd2d088a97472a685576c";
> -    sha256 = "1q716gd7c7jlxzwpq5z4rjj5lsrn71ql2djphccdf9jannllqizn";
> +    rev   = "61f17e3c1d109b65ef7e3e3ea1d06961da130afc";

Thanks for the suggestion, fixed

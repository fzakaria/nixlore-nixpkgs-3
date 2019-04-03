From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add latexrun package
Date: Wed, 03 Apr 2019 17:21:51 +0000
Message-ID: <58939.rc271848705@nixpkgs.nixlore.dev>
In-Reply-To: <58939.rc271822307@nixpkgs.nixlore.dev>
References: <58939@nixpkgs.nixlore.dev> <58939.rc271822307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58939#discussion_r271848705
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/latexrun/default.nix b/pkgs/tools/typesetting/tex/latexrun/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenvNoCC, fetchFromGitHub, python3 }:
> +
> +stdenvNoCC.mkDerivation {

I tried that first, but it complained about needing a `setup.py`. Since this package doesn't require any libraries other than the standard library, I figured this is fine.

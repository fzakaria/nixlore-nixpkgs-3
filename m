From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 11:29:11 +0000
Message-ID: <53734.rc311502589@nixpkgs.nixlore.dev>
In-Reply-To: <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311502589
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +
> +let noweb = stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "2.12";
> +  pname = "noweb";
> +  tlType = "run";
> +
> +  src = fetchFromGitHub {

Please provide proof this change is valid, preferably citing a source from the original url.

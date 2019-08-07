From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 20:13:58 +0000
Message-ID: <53734.rc311742770@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311502589@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311502589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311742770
X-GitHub-Login: lilyball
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

Though maybe it's worth someone (ideally the OP here) dropping a line to Norman at his Tufts email suggesting that he should link to his GitHub on his page so as to prove that it's really his.

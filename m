From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 19:04:16 +0000
Message-ID: <53734.rc311715269@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311502589@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311502589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311715269
X-GitHub-Login: yurrriq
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

What sort of proof do you want? Recent (as in the last couple years) development has been committed to the GitHub repo: https://github.com/nrnrnr/noweb

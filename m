From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Thu, 11 Oct 2018 21:51:32 +0000
Message-ID: <45890.rc224615618@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.511d651e583c@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.511d651e583c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224615618
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempita/default.nix b/pkgs/development/python-modules/tempita/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0f33jjjs5rvp7ar2j6ggyfykcrsrn04jaqcq71qfvycf6b7nw3rn";
> +  };
> +
> +  buildInputs = [ nose ];
> +
> +  meta = {
> +    homepage = https://github.com/gjhiggins/tempita;
> +    description = "A very small text templating language";

Would be nice to have a license here (ref https://github.com/NixOS/nixpkgs/issues/43716), but the repo doesn't have any and we would have to assume worst-case and make it unfree, but that would be kinda disappointing to have all its dependents be unfree too because of that, so I'd be okay with leaving it out.

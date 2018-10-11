From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Thu, 11 Oct 2018 22:04:04 +0000
Message-ID: <45890.rc224618524@nixpkgs.nixlore.dev>
In-Reply-To: <45890.rc224615618@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.rc224615618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224618524
X-GitHub-Login: lopsided98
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

According the original author's archived website (https://web.archive.org/web/20150301124031/http://pythonpaste.org:80/tempita/license.html), it is MIT licensed.
